{
  lib,
  pkgs,
  ...
}:

let
  # Xwayland initially starts with its built-in `us` QWERTY keymap and
  # gamescope only pushes its configured keymap on first keyboard focus. Wine
  # detects the keymap at startup and doesn't pick up the change, so it can be
  # too late. Set it explicitly before Proton starts to avoid this race.
  xwayland-colemak = pkgs.writeShellScript "xwayland-colemak" ''
    ${lib.getExe pkgs.setxkbmap} -layout us -variant colemak
    exec "$@"
  '';
in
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

    # gamescope uses the last `-W` and `-H`
    gamescopeArgs = [
      "-W"
      "1920"
      "-H"
      "1080"
      "-r"
      "120"
      "--mangoapp"
    ];

    extraConfig = ''
      command="gamemoderun ${xwayland-colemak} $command"
    '';

    apps = {
      # Idle Calibur
      "1674890".environment.TZ = null;

      # Limbus Company
      "1973530" = { };

      # Slay the Spire
      "646570".extraGamescopeArgs = [
        "-W"
        "3840"
        "-H"
        "2160"
      ];

      # Terraria
      "105600" = {
        environment.SDL_AUDIODRIVER = "alsa";
        extraGamescopeArgs = [ "--expose-wayland" ];
      };
    };
  };
}
