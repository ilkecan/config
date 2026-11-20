{
  lib,
  options,
  pkgs,
  ...
}:

let
  opt = options.programs.dank-material-shell;

  inherit (lib._.ilkecan)
    importsFromDirectory
    ;
in
{
  imports = importsFromDirectory ./.;

  home.packages = with pkgs; [
    unstable.dux-search
  ];

  programs.dank-material-shell = {
    enable = true;
    package = pkgs.unstable.dux-shell;

    # Core features
    enableAudioWavelength = true; # Audio visualizer (cava)
    enableCalendarEvents = true; # Calendar integration (khal)
    enableDynamicTheming = true; # Wallpaper-based theming (matugen)
    enableSystemMonitoring = true; # System monitoring widgets (dgop)
    enableVPN = true; # VPN management widget

    systemd = {
      enable = true; # Systemd service for auto-start
      restartIfChanged = true; # Auto-restart dms.service when dankMaterialShell changes
    };

    niri = {
      includes.filesToInclude = opt.niri.includes.filesToInclude.default ++ [
        "cursor"
        "windowrules"
      ];
    };

    clipboardSettings = {
    };

    session = {
    };

    settings = {
    };
  };

  xdg.configFile = {
    "niri/dms/binds.kdl".source = ./binds.kdl;
    "niri/dms/outputs.kdl".source = ./outputs.kdl;
  };
}
