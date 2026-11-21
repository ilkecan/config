{
  ...
}:

{
  programs.nixos-cli = {
    # https://github.com/nix-community/nixos-cli
    enable = true;
    settings = {
      use_nvd = true;

      apply = {
        use_nom = true;
      };
    };
  };
}
