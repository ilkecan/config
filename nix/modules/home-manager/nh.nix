{
  config,
  lib,
  user,
  ...
}:

let
  inherit (config.home)
    homeDirectory
    ;

in
{
  programs.nh.flake = lib.mkIf (user.configFlake != null) "${homeDirectory}/${user.configFlake}";
}
