{
  config,
  pkgs,
  lib,
  ...
}:

let
  inherit (lib)
    concatStringsSep
    ;

  cfg = config.programs.claude-code;
  pkg = pkgs.unstable.claude-code;

  # The file the HM module generates from `settings`; the path is hardcoded there.
  moduleSettingsFile = "${cfg.configDir}/settings.json";
  hmSettingsFile = "${cfg.configDir}/hm-settings.json";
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
          wrapProgram $out/bin/claude --add-flags "--settings ${hmSettingsFile}"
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
          CLAUDE_CODE_MODEL_CAPABILITIES = concatStringsSep "," [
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
