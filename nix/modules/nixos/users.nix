{
  config,
  lib,
  owner,
  users,
  ...
}:

let
  inherit (lib)
    mapAttrs
    mapAttrs'
    nameValuePair
    ;
in
{
  sops.secrets = mapAttrs' (
    name: _: nameValuePair "${name}-hashed-password" { neededForUsers = true; }
  ) users;

  users.users = mapAttrs (name: user: {
    hashedPasswordFile = config.sops.secrets."${name}-hashed-password".path;
    isNormalUser = true;
    inherit (user) shell;
  }) users;

  users.groups.wheel.members = [ owner.name ];

  nix.settings.trusted-users = [ owner.name ];
}
