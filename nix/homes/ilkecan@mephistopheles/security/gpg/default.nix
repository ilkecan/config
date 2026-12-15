{
  config,
  pkgs,
  ...
}:

let
  inherit (config.xdg)
    dataHome
    ;
in
{
  programs.gpg = {
    enable = true;
    homedir = "${dataHome}/gnupg";
    mutableKeys = false;
    mutableTrust = false;

    publicKeys = [
      {
        source = ./ilkecan.asc;
        trust = "ultimate";
      }
    ];

    settings = {
    };
  };

  services.gpg-agent = {
    enable = true;
    pinentry.package = pkgs.pinentry-qt;
  };
}
