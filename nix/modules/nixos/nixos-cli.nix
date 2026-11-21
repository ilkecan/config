{
  config,
  lib,
  owner,
  ...
}:

let
  inherit (lib)
    mkIf
    ;
in
{
  programs.nixos-cli.settings.config_location =
    mkIf (owner.configFlake != null)
      "${config.users.users.${owner.name}.home}/${owner.configFlake}";
}
