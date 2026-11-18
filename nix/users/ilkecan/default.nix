{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.home;

  inherit (lib._.ilkecan)
    importsFromDirectory
    ;
in

{
  imports = importsFromDirectory ./.;

  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "ilkecan";
  home.homeDirectory = "/home/${cfg.username}";

  home.packages = with pkgs; [
    anki # https://github.com/ankitects/anki
    diff-pdf # https://github.com/vslavik/diff-pdf
    gmailctl # https://github.com/mbrt/gmailctl
    img2pdf # https://gitlab.mister-muffin.de/josch/img2pdf
    overskride # https://github.com/kaii-lb/overskride
    pwvucontrol
    ruffle # https://github.com/ruffle-rs/ruffle
    telegram-desktop # https://github.com/NixOS/nixpkgs/issues/497549

    ast-grep # https://github.com/ast-grep/ast-grep
    bottom
    brightnessctl
    fastfetch
    fd
    file
    glow # https://github.com/charmbracelet/glow
    jq
    magic-wormhole
    microfetch
    ncdu
    page
    patchelf
    python3
    nodejs_latest
    ripgrep
    difftastic
    scrcpy
    sd
    trash-cli
    tree
    unstable.oscar # https://www.sleepfiles.com/OSCAR/
    xq-xml
  ];

  programs = {
    tealdeer = {
      enable = true;
      settings = {
        updates = {
          auto_update = true;
        };
      };
    };

    yazi = {
      enable = true;
      shellWrapperName = "y"; # https://github.com/nix-community/home-manager/pull/7178
    };
  };

  systemd.user = {
    enable = true;
    services = {
      # niri-flake-polkit = {
      #   description = "PolicyKit Authentication Agent provided by niri-flake";
      #   wantedBy = [ "niri.service" ];
      #   after = [ "graphical-session.target" ];
      #   partOf = [ "graphical-session.target" ];
      #   serviceConfig = {
      #     Type = "simple";
      #     ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
      #     Restart = "on-failure";
      #     RestartSec = 1;
      #     TimeoutStopSec = 10;
      #   };
      # };
    };
  };

  services.udiskie.enable = true;

  services.kdeconnect = {
    enable = true;
    indicator = true;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false; # TODO get rid of this
  };

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "25.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
