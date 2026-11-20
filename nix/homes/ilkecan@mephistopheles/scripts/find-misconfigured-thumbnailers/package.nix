{
  writers,
}:

# `nix` and `nix-locate` come from PATH on purpose:
#  - the user's own `nix`
#  - the nix-index-database `nix-locate` wrapper that brings the database
writers.writeNuBin "find-misconfigured-thumbnailers.nu" ./script.nu
