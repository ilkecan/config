{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.firefox.profiles.ilkecan = {
    id = 0;
    isDefault = true;
  };
}
