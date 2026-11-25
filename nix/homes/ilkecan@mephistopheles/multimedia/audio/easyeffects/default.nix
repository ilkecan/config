{
  lib,
  pkgs,
  ...
}:

let
  inherit (lib._.ilkecan)
    callExpression
    importTree
    ;
in
{
  services.easyeffects = {
    # https://github.com/wwmm/easyeffects
    enable = true;

    # https://github.com/wwmm/easyeffects/wiki/Community-Presets
    extraPresets = importTree {
      root = ./presets;
      importFn = callExpression pkgs;
      depth = 1;
    };
  };

  xdg.dataFile."easyeffects/autoload" = {
    source = ./autoload;
    recursive = true;
  };
}
