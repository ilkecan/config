{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib)
    getExe
    head
    match
    mkDefault
    ;

  geoProviderHost = head (match "https?://([^/:]+).*" config.services.geoclue2.geoProviderUrl);
in
{
  location.provider = "geoclue2";

  services = {
    automatic-timezoned = {
      enable = true;
    };

    geoclue2 = {
      enable = true;
    };
  };

  # GeoClue wedges if its first location query fails due to missing DNS, so
  # delay its start until the provider resolves.
  # https://github.com/maxbrunet/automatic-timezoned/issues/599#issuecomment-6321617969
  systemd.services.geoclue.serviceConfig = {
    ExecStartPre = "${getExe pkgs.getent} hosts ${geoProviderHost}";
    Restart = "on-failure";
    RestartSec = 3;
  };

  time.timeZone = mkDefault "Europe/Istanbul";
}
