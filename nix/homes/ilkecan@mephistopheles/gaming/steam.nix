{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    patched.samira # https://github.com/jsnli/Samira
    steamcmd
  ];

  programs.steam.config = {
    # https://github.com/different-name/steam-config-nix
    enable = true;
    onSteamRunning = "close";
    defaultCompatTool = pkgs.unstable.proton-ge-bin;

    apps = lib.mapAttrs (_: _: {
      rawLaunchOptions = "scb -- %command%";
    }) config.programs.scopebuddy.apps;
  };
}
