{
  lib,
  pkgs,
  ...
}:

let
  biosUpdateCheck = pkgs.writers.writeNuBin "bios-update-check.nu" ./update-check.nu;

  notifyOnUpdate = pkgs.writers.writeNuBin "bios-update-check-notify.nu" ''
    let result = ^${lib.getExe biosUpdateCheck} | complete
    print --no-newline $result.stdout
    print --stderr --no-newline $result.stderr

    match $result.exit_code {
      0 => {}
      100 => {
        ^${lib.getExe pkgs.libnotify} "BIOS update" ($result.stdout | str trim)
      }
      $code => { exit $code }
    }
  '';
in
{
  home.packages = [ biosUpdateCheck ];

  systemd.user.services.bios-update-check = {
    Unit = {
      Description = "Notify when Lenovo publishes a newer BIOS";
      After = [ "dms.service" ];
    };

    Service = {
      Type = "oneshot";
      ExecStart = lib.getExe notifyOnUpdate;
    };
  };

  systemd.user.timers.bios-update-check = {
    Unit = {
      Description = "Check for a newer BIOS daily";
    };

    Timer = {
      OnCalendar = "daily";
      Persistent = true;
    };

    Install = {
      WantedBy = [ "dms.service" ];
    };
  };
}
