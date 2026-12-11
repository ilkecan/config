{
  config,
  lib,
  ...
}:

{
  options = {
    meta = {
      system = lib.mkOption {
        type = lib.types.str;
        description = "The host's platform, used to select `pkgs` for its configurations.";
      };

      users = lib.mkOption {
        type = lib.types.listOf lib.types.str;
        description = "Users with an account on the host; each needs a `users/<user>.toml`.";
      };

      owner = lib.mkOption {
        type = lib.types.enum config.meta.users;
        description = "The user who administers the host.";
      };
    };

    data = { };
  };
}
