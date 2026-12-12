{
  inputs,
  lib,
}:

let
  # NUR's flake does not expose `repos.<name>.lib`, so call its overlay with a
  # `pkgs` that holds only `lib`.
  # TODO: use `inputs.nur.repos.ilkecan.lib` once
  # https://github.com/nix-community/NUR/pull/1314 is merged.
  nur = (inputs.nur.overlays.default null { inherit lib; }).nur;
in
lib.extend (
  final: _prev: {
    _ = {
      ilkecan = nur.repos.ilkecan.lib;
      repo = import ./repo.nix { lib = final; };
    };
  }
)
