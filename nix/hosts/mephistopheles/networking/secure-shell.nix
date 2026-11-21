{
  owner,
  ...
}:

{
  programs.mosh.enable = true;

  services = {
    fail2ban.enable = true;

    openssh = {
      enable = true;
      settings = {
        AllowUsers = [ owner.name ];
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };
}
