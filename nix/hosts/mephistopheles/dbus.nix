{
  ...
}:

let
  # TODO: remove once https://github.com/NixOS/nixpkgs/pull/549241 is merged
  logFilterPatterns = [ "~^Ignoring duplicate name" ];
in
{
  systemd.services = {
    dbus-broker.serviceConfig.LogFilterPatterns = logFilterPatterns;

    "user@" = {
      overrideStrategy = "asDropin";
      serviceConfig.LogFilterPatterns = logFilterPatterns;
    };
  };
}
