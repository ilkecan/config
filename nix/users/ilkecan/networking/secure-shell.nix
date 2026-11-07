{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    sshfs # https://github.com/libfuse/sshfs
    upterm # https://github.com/owenthereal/upterm
  ];

  services.ssh-agent = {
    enable = true;
  };
}
