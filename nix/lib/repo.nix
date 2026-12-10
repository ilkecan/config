{
  lib,
}:

let
  inherit (lib)
    hasSuffix
    id
    pathExists
    removeSuffix
    types
    ;

  inherit (lib._.ilkecan)
    importTree
    ;
in
{
  hasPatches = spec: spec.pulls != [ ] || spec.patches or [ ] != [ ];

  importablePaths =
    dir:
    importTree {
      root = dir;
      depth = 1;
      entryFilter =
        name: type:
        if type == "directory" then pathExists "${dir}/${name}/default.nix" else hasSuffix ".nix" name;
      importFn = id;
      normalizeNameFn = removeSuffix ".nix";
    };

  symlinkTo =
    pkgs: name: path:
    pkgs.runCommandLocal name { } "ln -s ${path} $out";

  types = {
    packageByName =
      pkgs: finalType:
      types.coercedTo (types.addCheck types.str (n: pkgs ? ${n})) (n: pkgs.${n}) finalType;
  };
}
