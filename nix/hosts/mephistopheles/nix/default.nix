{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  lock = lib.importJSON "${inputs.self}/flake.lock";

  resolveNodeName = lib._.ilkecan.resolveFlakeLockNodeName lock;

  pins = lib.mapAttrs (
    _: inputSpec: lock.nodes.${resolveNodeName inputSpec}.locked
  ) lock.nodes.${lock.root}.inputs;

  flakeRegistry = pkgs.writeText "flake-registry.json" (
    lib.toJSON {
      version = 2;
      flakes = lib.mapAttrsToList (id: to: {
        from = {
          type = "indirect";
          inherit id;
        };
        inherit to;
      }) pins;
    }
  );
in
{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  nix = {
    package = pkgs.unstable.nixVersions.latest;
    channel.enable = false;

    extraOptions = ''
      !include ${config.sops.templates.nix-access-tokens.path}
    '';

    settings = {
      experimental-features = [
        "ca-derivations"
        "flakes"
        "impure-derivations"
        "nix-command"
      ];

      flake-registry = flakeRegistry;

      auto-optimise-store = true;
      http-connections = 128; # default: 25
      http3 = true;
      keep-going = true;
      keep-outputs = true;
      # lint-absolute-path-literals = "warn";
      # lint-short-path-literals = "warn";
      lint-url-literals = "fatal";
      max-substitution-jobs = 128; # default: 16
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
  };
}
