{
  ...
}:

{
  programs.alacritty = {
    enable = true;
    theme = "solarized_dark";
    settings = {
      keyboard.bindings = [
        {
          key = "Return";
          mods = "Shift";
          chars = "\n";
        }
      ];
    };
  };
}
