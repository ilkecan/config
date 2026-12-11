{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.thunderbird = {
    enable = true;
  };
}
