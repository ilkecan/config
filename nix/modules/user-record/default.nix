{
  lib,
  pkgs,
  ...
}:

{
  options = {
    meta = { };

    data = {
      shell = lib.mkOption {
        type = lib._.repo.types.packageByName pkgs lib.types.shellPackage;
        description = "The user's login shell.";
      };

      terminal = lib.mkOption {
        type = lib.types.nullOr (lib._.repo.types.packageByName pkgs lib.types.package);
        default = null;
        description = "The user's terminal emulator, or null if the user has none.";
      };

      configFlake = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "Path of the user's working copy of this repository, relative to the user's home directory, or null if the user keeps none.";
      };
    };
  };
}
