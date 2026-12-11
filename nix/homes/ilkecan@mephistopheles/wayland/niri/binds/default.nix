{
  lib,
  user,
  ...
}:

let
  terminal = user.terminal.meta.mainProgram;
in
{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  programs.niri.settings.binds = {
    "Ctrl+WheelScrollLeft".action.focus-monitor-left = [ ];
    "Ctrl+WheelScrollRight".action.focus-monitor-right = [ ];
    "Mod+Return" = {
      hotkey-overlay.title = "Open a Terminal: ${terminal}";
      action.spawn = terminal;
    };

    "Print".action = lib.mkForce {
      spawn = [
        "dms"
        "ipc"
        "call"
        "niri"
        "screenshot"
      ];
    };
    "Ctrl+Print".action = lib.mkForce {
      spawn = [
        "dms"
        "ipc"
        "call"
        "niri"
        "screenshotScreen"
      ];
    };
    "Alt+Print".action = lib.mkForce {
      spawn = [
        "dms"
        "ipc"
        "call"
        "niri"
        "screenshotWindow"
      ];
    };
  };
}
