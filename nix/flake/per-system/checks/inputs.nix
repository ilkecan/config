{
  inputs,
  lib,
  ...
}:

let
  patchSpecs = lib._.ilkecan.importTree {
    root = ../../../inputs;
    depth = 1;
    normalizeNameFn = lib.removeSuffix ".nix";
  };
in
{
  perSystem =
    { pkgs, ... }:
    {
      checks = lib.mapAttrs' (
        name: _:
        let
          checkName = "input-${name}";
        in
        lib.nameValuePair checkName (lib._.repo.symlinkTo pkgs checkName inputs.${name})
      ) (lib.filterAttrs (_: lib._.repo.hasPatches) patchSpecs);
    };
}
