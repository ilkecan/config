{
  pkgs,
  ...
}:

{
  home = {
    packages = with pkgs; [
      gmailctl # https://github.com/mbrt/gmailctl
    ];

    file.".gmailctl/config.jsonnet".source = ./gmailctl.jsonnet;
  };
}
