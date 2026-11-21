{
  config,
  user,
  ...
}:

let
  inherit (config.home)
    homeDirectory
    ;

  inherit (config.xdg)
    userDirs
    ;

  githubDir = "${homeDirectory}/repos/git/github.com";
in
{
  programs.niri.settings.spawn-at-startup = [
    {
      argv = [
        "alacritty"
        "--class"
        "alacritty-config"
        "--working-directory"
        "${homeDirectory}/${user.configFlake}"
      ];
    }
    {
      argv = [
        "alacritty"
        "--class"
        "alacritty-nixpkgs"
        "--working-directory"
        "${githubDir}/NixOS/nixpkgs"
      ];
    }
    {
      argv = [
        "alacritty"
        "--class"
        "alacritty-nixpkgs-review"
        "--working-directory"
        "${githubDir}/NixOS/nixpkgs/review"
      ];
    }
    { argv = [ "firefox" ]; }
    { argv = [ "io.gitlab.news_flash.NewsFlash" ]; }
    { argv = [ "karere" ]; }
    {
      argv = [
        "nautilus"
        userDirs.download
      ];
    }
    {
      argv = [
        "solaar"
        "--window=hide"
      ];
    }
    {
      argv = [
        "steam"
        "-silent"
      ];
    }
    { argv = [ "thunderbird" ]; }
  ];
}
