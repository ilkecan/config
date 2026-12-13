{
  pkgs,
  ...
}:

{
  programs.dank-calendar = {
    enable = true;
    package = pkgs.dux-calendar;
    systemd.enable = true;
    settings = {
    };
  };
}
