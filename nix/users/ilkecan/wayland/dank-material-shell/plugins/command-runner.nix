{
  config,
  ...
}:

{
  programs.dank-material-shell.plugins.commandRunner = {
    enable = true;
    settings = {
      terminal = config.home.defaultTerminal.meta.mainProgram;
    };
  };
}
