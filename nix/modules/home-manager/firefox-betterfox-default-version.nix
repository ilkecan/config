{
  config,
  inputs,
  lib,
  ...
}:

let
  cfg = config.programs.firefox;
  firefoxVersion = lib.versions.majorMinor cfg.package.version;
  supportedVersions = lib.attrNames (import "${inputs.betterfox-nix}/data/firefox");
  version =
    if lib.elem firefoxVersion supportedVersions then
      firefoxVersion
    else
      lib.elemAt supportedVersions (lib.length supportedVersions - 2); # zero-based numbering & `last` is "main"
in
{
  programs.firefox.betterfox.version = lib.mkDefault version;
}
