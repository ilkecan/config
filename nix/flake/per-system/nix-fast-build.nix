{
  ...
}:

{
  perSystem =
    { pkgs, ... }:
    {
      nix-fast-build = {
        package = pkgs.unstable.nix-fast-build;
        args = {
          cachix-cache = "ilkecan";
          skip-cached = true;
        };
      };
    };
}
