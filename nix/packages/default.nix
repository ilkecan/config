{
  inputs,
  lib,
  system,
}:

let
  inherit (lib)
    optionalAttrs
    pathExists
    removeSuffix
    ;

  inherit (lib._.ilkecan)
    importTree
    ;

  localSystem = { inherit system; };

  config = {
    allowUnfree = true;
    permittedInsecurePackages = [
    ];
  };

  sharedOverlays = [
    inputs.nur.overlays.default
    inputs.llm-agents.overlays.shared-nixpkgs
    inputs.nix-alien.overlays.default
  ];

  importNixpkgs =
    nixpkgs: extraOverlays:
    import nixpkgs {
      inherit localSystem config;
      # `import` skips the version info that the nixpkgs flake adds to its
      # `lib` and `legacyPackages`.
      overlays = [ (_: _: { inherit (nixpkgs) lib; }) ] ++ sharedOverlays ++ extraOverlays;
    };
in
importNixpkgs inputs.nixpkgs [
  (_final: _prev: {
    unstable = importNixpkgs inputs.nixpkgs-unstable [ ];
    patched = importNixpkgs inputs.nixpkgs-patched [ ];
  })

  (final: _prev: {
    inherit (inputs.nix-ast-lint.packages.${final.stdenv.hostPlatform.system}) nix-ast-lint;
  })

  (_final: prev: {
    patched =
      let
        root = ./patched;
        attrs = importTree {
          inherit root;
          depth = 1;
          importFn = x: prev.patched.callPackage x { };
          normalizeNameFn = removeSuffix ".nix";
        };
      in
      prev.patched // optionalAttrs (pathExists root) attrs;
  })
]
