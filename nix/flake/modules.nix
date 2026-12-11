{
  lib,
  self,
  ...
}:

{
  flake.modules = lib._.ilkecan.importTree {
    root = "${self}/nix/modules";
    depth = 2;
    importFn = lib.id;
    normalizeNameFn = x: lib.toCamelCase (lib.removeSuffix ".nix" x);
  };
}
