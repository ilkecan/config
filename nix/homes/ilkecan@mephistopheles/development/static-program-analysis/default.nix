{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.packages = with pkgs; [
    keep-sorted # https://github.com/google/keep-sorted
    treefmt # https://github.com/numtide/treefmt
  ];
}
