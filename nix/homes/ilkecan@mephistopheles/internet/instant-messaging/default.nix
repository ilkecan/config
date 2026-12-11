{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.packages = with pkgs; [
    karere
    signal-desktop
  ];
}
