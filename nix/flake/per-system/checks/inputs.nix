{
  inputs,
  lib,
  ...
}:

let
  inherit (lib)
    filterAttrs
    mapAttrs'
    nameValuePair
    removeSuffix
    ;

  inherit (lib._.ilkecan)
    importTree
    ;

  inherit (lib._.repo)
    hasPatches
    symlinkTo
    ;

  patchSpecs = importTree {
    root = ../../../inputs;
    depth = 1;
    normalizeNameFn = removeSuffix ".nix";
  };
in
{
  perSystem =
    { pkgs, ... }:
    {
      checks = mapAttrs' (
        name: _:
        let
          checkName = "input-${name}";
        in
        nameValuePair checkName (symlinkTo pkgs checkName inputs.${name})
      ) (filterAttrs (_: hasPatches) patchSpecs);
    };
}
