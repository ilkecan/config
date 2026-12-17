{
  config,
  lib,
  pkgs,
  ...
}:

{
  programs.gpg = {
    enable = true;
    homedir = "${config.xdg.dataHome}/gnupg";
    mutableKeys = false;
    mutableTrust = false;

    publicKeys = [
      {
        source = ./ilkecan.asc;
        trust = "ultimate";
      }
    ];

    settings = {
      default-key = "76CC66062AEBDD5C34CB1797FA2693580F3C44C5";
    };
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-qt;
    defaultCacheTtl = lib._.ilkecan.INT_MAX;
    maxCacheTtl = lib._.ilkecan.INT_MAX;
  };

  systemd.user.services.gpg-agent-clear-cache = {
    Unit = {
      Description = "Clear the gpg-agent passphrase cache when the session locks";
    };

    Service = {
      Type = "oneshot";
      ExecStart = "${lib.getExe' config.programs.gpg.package "gpgconf"} --reload gpg-agent";
    };

    Install = {
      WantedBy = [ "lock.target" ];
    };
  };
}
