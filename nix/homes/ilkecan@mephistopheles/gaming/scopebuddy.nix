{
  lib,
  pkgs,
  ...
}:

{
  programs.scopebuddy = {
    # https://github.com/OpenGamingCollective/ScopeBuddy
    enable = true;
    package = pkgs.scopebuddy;

    environment = {
      LC_CTYPE = "en_US.UTF-8";
      LC_MESSAGES = "en_US.UTF-8";

      # Steam sets MANGOHUD=1 for its games. In gamescope, `--mangoapp`
      # replaces that Vulkan layer and also covers OpenGL games.
      MANGOHUD = null;

      QT_QPA_PLATFORMTHEME = "";
      XKB_DEFAULT_LAYOUT = "us";
      XKB_DEFAULT_VARIANT = "colemak";
    };

    gamescopeArgs = [
      "-W"
      "1920"
      "-H"
      "1080"
      "-r"
      "120"
      "--mangoapp"
    ];

    commandPrefix = [
      "gamemoderun"
      # set gamescope's Xwayland keymap before Proton starts (it boots as `us` QWERTY)
      "sh"
      "-c"
      ''${lib.getExe pkgs.setxkbmap} -layout us -variant colemak; exec "$@"''
      "sh"
    ];

    apps = {
      # Idle Calibur
      "1674890".environment.TZ = null;

      # Limbus Company
      "1973530" = { };

      # Slay the Spire
      "646570".gamescopeArgs = [
        "-W"
        "3840"
        "-H"
        "2160"
        "-r"
        "120"
        "--mangoapp"
      ];

      # Terraria
      "105600" = {
        environment.SDL_AUDIODRIVER = "alsa";
        gamescopeArgs = [
          "--expose-wayland"
          "-W"
          "1920"
          "-H"
          "1080"
          "-r"
          "120"
          "--mangoapp"
        ];
      };
    };
  };
}
