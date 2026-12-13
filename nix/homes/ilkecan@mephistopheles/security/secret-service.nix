{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    gcr_3 # gnome-keyring's unlock dialog (gcr-prompter). gcr_4 does not ship it.
    seahorse
  ];

  services = {
    gnome-keyring.enable = true;
  };
}
