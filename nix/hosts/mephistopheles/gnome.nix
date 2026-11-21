{
  owner,
  ...
}:

{
  programs.dconf.enable = true;
  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = owner.terminal.meta.mainProgram;
  };
}
