{
  ...
}:

{
  perSystem =
    { ... }:
    {
      nix-fast-build = {
        args = {
          cachix-cache = "ilkecan";
          skip-cached = true;
        };
      };
    };
}
