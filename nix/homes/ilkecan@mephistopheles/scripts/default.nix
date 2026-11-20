{
  pkgs,
  ...
}:

let
  inherit (pkgs)
    callPackage
    ;
in
{
  home.packages = [
    (callPackage ./find-misconfigured-thumbnailers/package.nix { })
    (callPackage ./format-subtitle/package.nix { })
  ];
}
