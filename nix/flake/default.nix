{
  inputs,
  ...
}:

{
  imports = [
    inputs.flake-parts.flakeModules.flakeModules
    inputs.flake-parts.flakeModules.modules
    inputs.git-hooks.flakeModule
    inputs.home-manager.flakeModules.default
    inputs.nur.repos.ilkecan.flakeModules.flint-git-hook
    inputs.nur.repos.ilkecan.flakeModules.nix-fast-build
    inputs.nur.repos.ilkecan.flakeModules.per-system-flake-inputs

    ../modules/flake # dogfood

    ./args
    ./flake-modules.nix
    ./home-configurations.nix
    ./home-modules.nix
    ./modules.nix
    ./nixos-configurations.nix
    ./nixos-modules.nix
    ./per-system
  ];

  debug = true;

  systems = [
    "x86_64-linux"
  ];
}
