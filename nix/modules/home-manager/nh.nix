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

  inherit (lib)
    mkIf
    ;
in
{
  programs.nh.flake = mkIf (user.configFlake != null) "${homeDirectory}/${user.configFlake}";
}
