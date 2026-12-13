{
  owner = "NixOS";
  repo = "nixpkgs";
  input = "nixpkgs-unstable";
  name = "nixpkgs-patched";
  pulls = [
    {
      number = "601562";
      hash = "sha256-OqJ6gA+ZqUMUiwW+t68KAfq8lt15DnOJmQ0zjsKrAFc=";
    } # samira: fix build with system sqlite
  ];
}
