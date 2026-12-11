{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  services = {
    playerctld.enable = true;
  };
}
