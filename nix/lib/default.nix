{
  inputs,
  lib,
  pkgs ? null,
}:

let
  nur = pkgs.nur or (inputs.nur.overlays.default null { inherit lib; }).nur;
in
lib.extend (
  final: _prev: {
    _ = {
      ilkecan = nur.repos.ilkecan.lib;
      repo = import ./repo.nix { lib = final; };
    };
  }
)
