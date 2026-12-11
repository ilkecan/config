{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.dank-material-shell = {
    managePluginSettings = true;
  };
}
