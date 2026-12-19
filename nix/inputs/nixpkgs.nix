{
  owner = "NixOS";
  repo = "nixpkgs";
  name = "nixpkgs";
  pulls = [
    {
      number = "584625";
      hash = "sha256-3YR8ZW9rekjPpt5ZpoVIxoR4EKaRE2JJwR84V1dp7+g=";
    } # nixos/systemd-boot: use a valid version string in boot entries
    {
      number = "599225";
      hash = "sha256-5hj4yn01vt92VaqHAaGsmJBRalHlZ3CTJKionXdDcoM=";
    } # [Backport release-26.11] nixos/plymouth: don't create empty emergency.service unit
    {
      number = "602405";
      hash = "sha256-3hk82sQLNEVt75KvFpscXMy/mwKgHJ5alfzlTBPDaXM=";
    } # nixos/geoclue2: configure the ip source added in geoclue 2.8
  ];
}
