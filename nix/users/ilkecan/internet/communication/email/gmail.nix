{
  config,
  pkgs,
  self',
  ...
}:

let
  user = config.home.username;
in
{
  home = {
    packages = with pkgs; [
      gmailctl # https://github.com/mbrt/gmailctl
    ];

    file.".gmailctl/config.jsonnet".source =
      "${self'}/nix/users/${user}/dotfiles/.gmailctl/config.jsonnet";
  };
}
