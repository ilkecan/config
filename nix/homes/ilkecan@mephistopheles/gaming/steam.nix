{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    patched.samira # https://github.com/jsnli/Samira
    steamcmd
  ];
}
