{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.thunderbird.profiles.ilkecan.isDefault = true;
}
