{
  config,
  lib,
  owner,
  users,
  ...
}:

{
  sops.secrets = lib.mapAttrs' (
    name: _: lib.nameValuePair "${name}-hashed-password" { neededForUsers = true; }
  ) users;

  users.users = lib.mapAttrs (name: user: {
    hashedPasswordFile = config.sops.secrets."${name}-hashed-password".path;
    isNormalUser = true;
    inherit (user) shell;
  }) users;

  users.groups.wheel.members = [ owner.name ];

  nix.settings.trusted-users = [ owner.name ];
}
