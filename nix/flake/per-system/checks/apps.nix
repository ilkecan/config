{
  lib,
  ...
}:

let
  inherit (lib)
    mapAttrs'
    nameValuePair
    ;

  inherit (lib._.repo)
    symlinkTo
    ;
in
{
  perSystem =
    { config, pkgs, ... }:
    {
      checks = mapAttrs' (
        name: app:
        let
          checkName = "app-${name}";
        in
        nameValuePair checkName (symlinkTo pkgs checkName app.program)
      ) config.apps;
    };
}
