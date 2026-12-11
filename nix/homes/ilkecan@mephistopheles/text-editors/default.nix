{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "neovide";
  };
}
