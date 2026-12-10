{
  ...
}:

{
  perSystem =
    { config, ... }:
    {
      apps.default = config.apps.nix-fast-build;
    };
}
