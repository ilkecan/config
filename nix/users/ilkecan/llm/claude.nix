{
  pkgs,
  lib,
  ...
}:

let
  inherit (lib)
    concatStringsSep
    ;
in
{
  home = {
    sessionVariables = {
      CLAUDE_CODE_DISABLE_AUTO_MEMORY = 1;
      # Undocumented; "-" turns a capability off for every model.
      CLAUDE_CODE_MODEL_CAPABILITIES = concatStringsSep "," [
        "-quizzical_shore" # shows the "summary" hint on server-summarized narration blocks, which Opus 5.5 otherwise renders exactly like normal replies
      ];
      ENABLE_TOOL_SEARCH = "true";
    };

    packages = with pkgs; [
      llm-agents.ccstatusline # https://github.com/sirmalloc/ccstatusline
    ];
  };

  programs = {
    claude-code = {
      enable = true;
      package = pkgs.unstable.claude-code;
      settings = {
      };
    };
  };
}
