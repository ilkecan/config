{
  ...
}:

{
  programs.zsh.enable = true;

  services = {
    accounts-daemon.enable = true; # https://danklinux.com/docs/dankmaterialshell/cli-doctor#accountsservice
    userborn.enable = true; # https://github.com/nikstur/userborn
  };

  users = {
    mutableUsers = false;
  };
}
