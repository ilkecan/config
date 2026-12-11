{
  lib,
  ...
}:

{
  perSystem =
    { config, pkgs, ... }:
    {
      checks = lib.mapAttrs' (
        name: app:
        let
          checkName = "app-${name}";
        in
        lib.nameValuePair checkName (lib._.repo.symlinkTo pkgs checkName app.program)
      ) config.apps;
    };
}
