{
  lib,
  pkgs,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home.packages = with pkgs; [
    dfu-util
    hw-probe
    hwinfo
    inxi
    libva-utils
    lm_sensors
    mesa-demos # for `eglinfo`
    pciutils
    usbutils # for `lsusb`
    vulkan-tools
  ];
}
