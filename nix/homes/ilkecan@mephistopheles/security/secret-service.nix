{
  lib,
  ...
}:

{
  # No Secret Service provider is wanted. niri-flake's home-manager module
  # enables gnome-keyring unconditionally.
  services.gnome-keyring.enable = lib.mkForce false;
}
