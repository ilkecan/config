{
  config,
  lib,
  ...
}:

{
  programs.dank-material-shell.plugins.dockerManager = {
    enable = true;
    settings = {
      dockerBinary = lib.mkIf config.services.podman.enable "podman";
    };
  };
}
