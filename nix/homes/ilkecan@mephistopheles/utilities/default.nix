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
        "--disable-ctrl-r" # leave Ctrl-R to fzf's history widget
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
