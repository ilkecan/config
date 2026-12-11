{
  ...
}:

{
  programs.nixos-cli = {
    # https://github.com/nix-community/nixos-cli
    enable = true;
    # Let `nixos option` fall back to building the list on demand instead of
    # using a build-time cache, to keep the evaluation cheaper.
    option-cache.enable = false;
    settings = {
      use_nvd = true;

      apply = {
        use_nom = true;
      };
    };
  };
}
