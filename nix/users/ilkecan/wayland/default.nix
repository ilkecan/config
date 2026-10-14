{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    id
    mkIf
    mkMerge
    ;

  inherit (lib._.ilkecan)
    importsFromDirectory
    ;

  inherit (builtins)
    any
    ;

  mozEnabled = any id (
    map (x: config.programs.${x}.enable) [
      "firefox"
      "thunderbird"
    ]
  );
in
{
  imports = importsFromDirectory ./.;

  dbus.packages = with pkgs; [
    nautilus # required for xdg-desktop-portal-gnome's FileChooser to work properly
  ];

  home = {
    packages = with pkgs; [
      slurp # https://github.com/emersion/slurp
      wayfreeze # https://github.com/Jappie3/wayfreeze
      wev
      wl-clipboard-rs
      wooz # https://github.com/negrel/wooz
      xeyes
      xwayland-satellite # https://github.com/Supreeeme/xwayland-satellite
    ];

    sessionVariables = mkMerge [
      {
        NIXOS_OZONE_WL = 1;
      }
      (mkIf mozEnabled {
        MOZ_ENABLE_WAYLAND = 1;
        MOZ_USE_XINPUT2 = 1;
      })
      (mkIf config.qt.enable {
        QT_QPA_PLATFORM = "wayland";
      })
      # NOTE: custom keyboard layout doesn't work as of 2026-01-10.
      # (mkIf os.config.programs.steam.enable {
      #   PROTON_ENABLE_WAYLAND = 1;
      # })
    ];
  };

  programs = {
    alacritty.enable = true;
  };

  services = {
    udiskie = {
      enable = true;
      automount = true;
      notify = true;
    };

    # walker = {
    #   enable = true;
    #   systemd.enable = true;
    #   settings = {
    #     app_launch_prefix = "";
    #     as_window = false;
    #     close_when_open = false;
    #     disable_click_to_close = false;
    #     force_keyboard_focus = false;
    #     hotreload_theme = false;
    #     locale = "";
    #     monitor = "";
    #     terminal_title_flag = "";
    #     theme = "default";
    #     timeout = 0;
    #   };
    # };
  };
}
