{
  user,
  ...
}:

{
  programs.dank-material-shell.plugins.commandRunner = {
    enable = true;
    settings = {
      terminal = user.terminal.meta.mainProgram;
    };
  };
}
