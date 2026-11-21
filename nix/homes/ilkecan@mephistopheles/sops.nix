{
  config,
  self',
  user,
  ...
}:

let
  inherit (config.home)
    homeDirectory
    ;
  cfg = config.sops;
in
{
  sops = {
    age.keyFile = "${homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = "${self'}/secrets/users/${user.name}.yaml";

    secrets = {
      cachix-auth-token = { };
      github-access-token = { };
    };

    templates = {
      github-mpc-server-env = {
        content = ''
          GITHUB_PERSONAL_ACCESS_TOKEN=${cfg.placeholder.github-access-token}
        '';
      };
    };
  };
}
