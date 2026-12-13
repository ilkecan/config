{
  lib,
  pkgs,
  ...
}:

{
  programs.scopebuddy = {
    # https://github.com/OpenGamingCollective/ScopeBuddy
    enable = true;
    package = pkgs.unstable.scopebuddy;

    environment = {
      LC_CTYPE = "en_US.UTF-8";
      LC_MESSAGES = "en_US.UTF-8";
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
      "646570".gamescopeArgs = [
        "-W"
        "3840"
        "-H"
        "2160"
        "-r"
        "120"
      ];

      "1674890".environment.TZ = null;
    };
  };
}
