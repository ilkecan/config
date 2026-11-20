{
  pkgs,
  ...
}:

{
  programs.dank-calendar = {
    enable = true;
    package = pkgs.unstable.dux-calendar;
    systemd.enable = true;
    settings = {
    };
  };
}
