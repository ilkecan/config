{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.programs.claude-code;
  pkg = pkgs.unstable.claude-code;

  # The file the HM module generates from `settings`; the path is hardcoded there.
  moduleSettingsFile = "${cfg.configDir}/settings.json";
  hmSettingsFile = "${cfg.configDir}/hm-settings.json";

  # The server can replace the text a model writes before a tool call with a
  # summary. Claude Code 2.1.346 addresses this with the exact paragraph below,
  # but only for models with the `fable_5_mitigations` capability.
  #
  # Use `grep -a -o -P 'Text you write between tool calls.{0,400}'` to update.
  finalMessagePrompt = pkgs.writeText "claude-code-final-message-prompt.txt" ''
    Text you write between tool calls may not be shown to the user. Everything the user needs from this turn, including answers, summaries, findings, conclusions, and deliverables, must be in the final text message of your turn, with no tool calls after it. Keep text between tool calls to brief status notes. If something important appeared only mid-turn or in your thinking, restate it in that final message.
  '';
in
{
  home = {
    # Claude Code saves runtime changes to settings.json, so it is left mutable
    # and the declarative settings are layered above it through `--settings`.
    file = {
      ${moduleSettingsFile}.enable = false;
      ${hmSettingsFile}.source = config.home.file.${moduleSettingsFile}.source;
    };

    packages = with pkgs; [
      llm-agents.ccstatusline # https://github.com/sirmalloc/ccstatusline
    ];
  };

  programs = {
    claude-code = {
      enable = true;
      package = pkgs.symlinkJoin {
        inherit (pkg) pname version meta;
        paths = [ pkg ];
        nativeBuildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/claude \
            --add-flags "--settings ${hmSettingsFile}" \
            --add-flags "--append-system-prompt-file ${finalMessagePrompt}"
        '';
      };

      settings = {
        autoCompactEnabled = false;
        autoMemoryEnabled = false;
        awaySummaryEnabled = false;
        editorMode = "vim";
        enableArtifact = false;
        enabledPlugins = {
          "ast-grep@ast-grep-marketplace" = false;
          "cc-plugin-agents-md@builtin" = false;
          "cc-plugin-diff@builtin" = false;
          "cc-plugin-plugin-authoring@builtin" = false;
          "cc-plugin-telemetry@builtin" = false;
          "clangd-lsp@claude-plugins-official" = false;
          "lua-lsp@claude-plugins-official" = false;
          "pyright-lsp@claude-plugins-official" = false;
          "rust-analyzer-lsp@claude-plugins-official" = false;
          "typescript-lsp@claude-plugins-official" = false;
        };
        env = {
          # Undocumented; "-" turns a capability off for every model.
          CLAUDE_CODE_MODEL_CAPABILITIES = lib.concatStringsSep "," [
            "-quizzical_shore" # keep the "summary" hint on narration even if the server enables it
          ];
        };
        # Not the module's `marketplaces` option: that also takes over plugins/known_marketplaces.json.
        extraKnownMarketplaces = {
          ast-grep-marketplace.source = {
            source = "github";
            repo = "ast-grep/agent-skill";
          };
        };
        feedbackDrafts = "off";
        hooks = {
          Notification = [
            {
              matcher = "";
              hooks = [
                {
                  type = "command";
                  command = "notify-send 'Claude Code' 'Claude Code needs your attention'";
                }
              ];
            }
          ];
        };
        model = "opus";
        modelSettings = {
          claude-haiku-5-5.effortLevel = "low";
          claude-opus-5-5.effortLevel = "high";
        };
        permissions.defaultMode = "auto";
        statusLine = {
          type = "command";
          command = "ccstatusline";
          padding = 0;
        };
        switchModelsOnFlag = false;
        tui = "fullscreen";
      };
    };
  };
}
