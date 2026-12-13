{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.packages = with pkgs; [
    age
    bubblewrap # https://github.com/containers/bubblewrap
    gitleaks # https://github.com/gitleaks/gitleaks
    sandbox-runtime # https://github.com/anthropics/sandbox-runtime
    ripsecrets # https://github.com/sirwart/ripsecrets
    sops
    ssh-to-age
    trufflehog # https://github.com/trufflesecurity/trufflehog
  ];
}
