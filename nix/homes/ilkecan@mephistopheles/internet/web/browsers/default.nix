{
  lib,
  ...
}:

{
  imports = lib._.ilkecan.importsFromDirectory ./.;

  home = {
    sessionVariables = {
      BROWSER = "firefox";
    };
  };
}
