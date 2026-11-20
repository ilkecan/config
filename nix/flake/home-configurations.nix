{
  config,
  inputs,
  self,
  withSystem,
  ...
}:

let
  mkHomeConfiguration =
    system: modulesPath: hostConfig:
    let
      module =
        {
          inputs',
          lib',
          lib,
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
            inputs.nvf.homeManagerModules.default
            inputs.optnix.outputs.homeModules.optnix
            inputs.sops-nix.homeModules.sops
            inputs.stylix.homeModules.stylix

            config.flake.homeModules.default

            modulesPath
          ];

          extraSpecialArgs = {
            inherit
              hostConfig
              inputs
              inputs'
              lib'
              self'
              ;
            osConfig = hostConfig; # keep this since it is an established HM convention
          };
        };
    in
    withSystem system module;
in
{
  flake.homeConfigurations = {
    ilkecan =
      mkHomeConfiguration "x86_64-linux" "${self}/nix/homes/ilkecan@mephistopheles"
        config.flake.nixosConfigurations.mephistopheles.config;
  };
}
