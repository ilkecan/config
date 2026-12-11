{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home = {
    sessionVariables = {
      MANPAGER = "nvim +Man!";
      PAGER = "page";
    };

    packages = with pkgs; [
      _7zz
      just
      libnotify # `notify-send`
      lz4
      page
      watchexec
    ];
  };
}
