{
  owner = "NixOS";
  repo = "nixpkgs";
  input = "nixpkgs-unstable";
  name = "nixpkgs-patched";
  pulls = [
    {
      number = "581089";
      hash = "sha256-FIIZkdh1MNETDqpACwcwe4hlsAxDc8hG742JmipNZ7Q=";
    } # yaak: fix build with wasm-pack 0.15.1
  ];
}
