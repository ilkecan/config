{
  lib,
  pkgs,
  ...
}:

let
  inherit (lib._.ilkecan)
    importsFromDirectory
    ;
in
{
  imports = importsFromDirectory ./.;

  home.packages = with pkgs; [
    unstable.devenv
    prek # https://github.com/j178/prek
    pkgs.patched.yaak # Error: Expected exactly one .wasm file in the compiler artifact, but found []
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };
}
