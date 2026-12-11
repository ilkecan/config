{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.packages = with pkgs; [
    xdg-utils
  ];

  xdg = {
    enable = true;
  };
}
