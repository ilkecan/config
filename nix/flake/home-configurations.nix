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
  mkHomeConfiguration =
    name: configurationModule:
    let
      parts = lib.splitString "@" name;
      userName = lib.elemAt parts 0;
      hostName = lib.elemAt parts 1;

      inherit (records.hosts.${hostName}.meta) system;

      host = records.hosts.${hostName}.data system;
      user = records.users.${userName}.data system;

      module =
        {
          inputs',
          pkgs,
          self',
          ...
        }:
        inputs.home-manager.lib.homeManagerConfiguration {
          inherit lib pkgs;

          modules = [
            inputs.betterfox-nix.homeModules.betterfox
            inputs.dux-calendar.homeModules.dank-calendar
            inputs.dux-plugin-registry.homeModules.default
            inputs.dux-shell.homeModules.dank-material-shell
            inputs.dux-shell.homeModules.niri
            inputs.mcp-servers-nix.homeManagerModules.default
            inputs.niri-flake.homeModules.niri
            inputs.niri-flake.homeModules.stylix
            inputs.nix-flatpak.homeManagerModules.nix-flatpak
            inputs.nix-index-database.homeModules.default
            inputs.nixcord.homeModules.nixcord
            inputs.nur.repos.ilkecan.homeModules.byedpi
            inputs.nur.repos.ilkecan.homeModules.omp
            inputs.nur.repos.ilkecan.homeModules.scopebuddy
            inputs.nvf.homeManagerModules.default
            inputs.optnix.outputs.homeModules.optnix
            inputs.sops-nix.homeModules.sops
            inputs.steam-config-nix.homeModules.default
            inputs.stylix.homeModules.stylix

            config.flake.homeModules.default

            configurationModule
          ];

          extraSpecialArgs = {
            inherit
              host
              inputs
              inputs'
              self'
              user
              ;
          };
        };
    in
    withSystem system module;
in
{
  flake.homeConfigurations = lib.mapAttrs mkHomeConfiguration (
    lib._.repo.importablePaths "${self}/nix/homes"
  );
}
