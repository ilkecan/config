{
  config,
  inputs,
  lib,
  records,
  self,
  withSystem,
  ...
}:

let
  inherit (lib)
    genAttrs
    mapAttrs
    ;

  mkNixosConfiguration =
    name: configurationModule:
    let
      hostRecord = records.hosts.${name};
      inherit (hostRecord.meta) system;

      host = hostRecord.data system;
      users = genAttrs hostRecord.meta.users (user: records.users.${user}.data system);
      owner = users.${hostRecord.meta.owner};

      module =
        {
          inputs',
          lib',
          lib,
          pkgs,
          self',
          ...
        }:
        inputs.nixpkgs.lib.nixosSystem {
          modules = [
            inputs.nixpkgs.nixosModules.readOnlyPkgs
            { nixpkgs.pkgs = pkgs; }

            inputs.disko.nixosModules.disko
            inputs.impermanence.nixosModules.impermanence
            inputs.nix-gaming.nixosModules.pipewireLowLatency
            inputs.nix-gaming.nixosModules.platformOptimizations
            inputs.nix-gaming.nixosModules.wine
            inputs.nixos-cli.nixosModules.nixos-cli
            inputs.sops-nix.nixosModules.sops

            config.flake.nixosModules.default

            configurationModule
          ];

          specialArgs = {
            inherit
              host
              inputs
              inputs'
              lib
              lib'
              owner
              self'
              users
              ;
          };
        };
    in
    withSystem system module;
in
{
  flake.nixosConfigurations = mapAttrs mkNixosConfiguration (
    lib._.repo.importablePaths "${self}/nix/hosts"
  );
}
