{
  lib,
  config,
  ...
}:

let
  inherit (lib)
    mkForce
    ;

  inherit (lib._.ilkecan)
    importsFromDirectory
    ;

  terminal = config.home.defaultTerminal.meta.mainProgram;
in
{
  imports = importsFromDirectory ./.;

  programs.niri.settings.binds = {
    "Ctrl+WheelScrollLeft".action.focus-monitor-left = [ ];
    "Ctrl+WheelScrollRight".action.focus-monitor-right = [ ];
    "Mod+Return" = {
      hotkey-overlay.title = "Open a Terminal: ${terminal}";
      action.spawn = terminal;
    };

    "Print".action = mkForce {
      spawn = [
        "dms"
        "ipc"
        "call"
        "niri"
        "screenshot"
      ];
    };
    "Ctrl+Print".action = mkForce {
      spawn = [
        "dms"
        "ipc"
        "call"
        "niri"
        "screenshotScreen"
      ];
    };
    "Alt+Print".action = mkForce {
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
