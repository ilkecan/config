{
  config,
  lib,
  ...
}:

let
  cfg = config.sops;

  nixAccessTokens = {
    "github.com" = cfg.placeholder.github-access-token;
  };
in
{
  sops = {
    secrets = {
      github-access-token = { };
    };

    templates = {
      nix-access-tokens = {
        content = ''
          access-tokens = ${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "${n}=${v}") nixAccessTokens)}
        '';
        group = config.users.groups.wheel.name;
        mode = "0440";
      };
    };
  };
}
