{
  ...
}:

{
  programs.dconf.enable = true;
  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "alacritty"; # TODO: owner.terminal once records land
  };
}
