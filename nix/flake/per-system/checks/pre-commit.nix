{
  ...
}:

let
  name = "check-pre-commit";
in
{
  perSystem =
    { config, ... }:
    {
      checks.${name} = config.pre-commit.settings.run.overrideAttrs { inherit name; };
    };
}
