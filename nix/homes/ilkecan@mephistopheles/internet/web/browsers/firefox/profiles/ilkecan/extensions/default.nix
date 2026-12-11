{
  lib,
  ...
}:

{
  # https://gitlab.com/rycee/nur-expressions/-/raw/master/pkgs/firefox-addons/addons.json

  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.firefox.profiles.ilkecan.extensions = {
    force = true;
    exhaustivePermissions = true;
    exactPermissions = true;
  };
}
