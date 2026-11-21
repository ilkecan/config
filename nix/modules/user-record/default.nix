{
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    mkOption
    types
    ;

  inherit (lib._.repo.types)
    packageByName
    ;
in
{
  options = {
    meta = { };

    data = {
      shell = mkOption {
        type = packageByName pkgs types.shellPackage;
        description = "The user's login shell.";
      };

      terminal = mkOption {
        type = types.nullOr (packageByName pkgs types.package);
        default = null;
        description = "The user's terminal emulator, or null if the user has none.";
      };

      configFlake = mkOption {
        type = types.nullOr types.str;
        default = null;
        description = "Path of the user's working copy of this repository, relative to the user's home directory, or null if the user keeps none.";
      };
    };
  };
}
