{
  lib,
  pkgs,
  ...
}:

{
  services.easyeffects = {
    # https://github.com/wwmm/easyeffects
    enable = true;

    # https://github.com/wwmm/easyeffects/wiki/Community-Presets
    extraPresets = lib._.ilkecan.importTree {
      root = ./presets;
      importFn = lib._.ilkecan.callExpression pkgs;
      depth = 1;
    };
  };

  xdg.dataFile."easyeffects/autoload" = {
    source = ./autoload;
    recursive = true;
  };
}
