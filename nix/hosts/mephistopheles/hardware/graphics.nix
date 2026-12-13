{
  pkgs,
  ...
}:

{
  boot.kernelParams = [
    "i915.enable_guc=3" # https://wiki.archlinux.org/title/Intel_graphics#Enable_GuC_/_HuC_firmware_loading
  ];

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      # Built from the system's nixpkgs since the driver is loaded into every
      # graphical program.
      # TODO: remove once nixpkgs' Mesa includes commit 0d6029ef5d8.
      package = pkgs.callPackage ../../../packages/patched/mesa.nix { };
      package32 = pkgs.pkgsi686Linux.callPackage ../../../packages/patched/mesa.nix { };
    };

    intel-gpu-tools.enable = true; # for `intel_gpu_top`
  };
}
