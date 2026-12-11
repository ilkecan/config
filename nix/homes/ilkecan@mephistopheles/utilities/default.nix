{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs = {
    atuin = {
      enable = true;
      flags = [
      ];

      daemon = {
        enable = true;
      };

      forceOverwriteSettings = true;
      settings = {
        enter_accept = true;
      };
    };
  };
}
