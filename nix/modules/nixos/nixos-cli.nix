{
  config,
  lib,
  owner,
  ...
}:

{
  programs.nixos-cli.settings.config_location =
    lib.mkIf (owner.configFlake != null)
      "${config.users.users.${owner.name}.home}/${owner.configFlake}";
}
