{
  config,
  lib,
  ...
}:

let
  inherit (lib)
    mkOption
    types
    ;
in
{
  options = {
    meta = {
      system = mkOption {
        type = types.str;
        description = "The host's platform, used to select `pkgs` for its configurations.";
      };

      users = mkOption {
        type = types.listOf types.str;
        description = "Users with an account on the host; each needs a `users/<user>.toml`.";
      };

      owner = mkOption {
        type = types.enum config.meta.users;
        description = "The user who administers the host.";
      };
    };

    data = { };
  };
}
