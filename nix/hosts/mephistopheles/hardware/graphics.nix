{
  pkgs,
  ...
}:

{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      # Built from the system's nixpkgs since the driver is loaded into every
      # graphical program.
      # TODO: remove once nixpkgs' Mesa includes commit 0d6029ef5d8.
      package = pkgs.callPackage ../../../packages/patched/mesa.nix { };
      package32 = pkgs.pkgsi686Linux.callPackage ../../../packages/patched/mesa.nix { };

      # Mesa has no Intel VA-API driver, and nixos-facter does not add one.
      extraPackages = with pkgs; [
        intel-compute-runtime # OpenCL and Level Zero
        intel-media-driver # VA-API
        vpl-gpu-rt # Quick Sync (oneVPL)
      ];

      extraPackages32 = with pkgs.pkgsi686Linux; [
        intel-media-driver
      ];
    };

    intel-gpu-tools.enable = true; # for `intel_gpu_top`
  };
}
