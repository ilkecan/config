{
  config,
  lib,
  pkgs,
  self',
  user,
  ...
}:

let
  inherit (lib)
    attrNames
    escapeShellArg
    genAttrs
    genAttrs'
    mergeAttrsList
    nameValuePair
    ;

  configFlake = "${config.home.homeDirectory}/${user.configFlake}";

  # Use `options-list-cmd` instead of `options-list-file` to keep the home
  # decoupled from other configurations and its evaluation cheaper.
  mkOptionsListCmd =
    flake:
    {
      attrPath,
      libExpr,
      optionsExpr ? "x.options",
    }:
    let
      apply = "x: builtins.filter (o: o.visible && !o.internal) (${libExpr}.optionAttrSetToDocList (${optionsExpr}))";
    in
    "nix eval --json ${flake}#${attrPath} --apply ${escapeShellArg apply}";

  mkEvaluator = flake: attrPath: "nix eval ${flake}#${attrPath}.{{ .Option }}";

  mkFlakePartsScope = flake: {
    description = "flake-parts top level configuration";
    options-list-cmd = mkOptionsListCmd flake {
      attrPath = "debug";
      libExpr = "x._module.specialArgs.lib";
      optionsExpr = ''removeAttrs x.options [ "perSystem" ]'';
    };
    evaluator = mkEvaluator flake "debug.config";
  };
  mkFlakePartsPerSystemScope = flake: system: {
    description = "flake-parts `perSystem` configuration for `${system}`";
    options-list-cmd = mkOptionsListCmd flake {
      attrPath = "allSystems.${system}.debug";
      libExpr = "x._module.args.pkgs.lib";
    };
    evaluator = mkEvaluator flake "allSystems.${system}.debug.config";
  };
  mkHomeManagerScope = flake: name: {
    description = "Home Manager configuration for `${name}`";
    options-list-cmd = mkOptionsListCmd flake {
      attrPath = "homeConfigurations.${name}";
      libExpr = "x.pkgs.lib";
    };
    evaluator = mkEvaluator flake "homeConfigurations.${name}.config";
  };
  mkNixosScope = flake: name: {
    description = "NixOS configuration for `${name}`";
    options-list-cmd = mkOptionsListCmd flake {
      attrPath = "nixosConfigurations.${name}";
      libExpr = "x.pkgs.lib";
    };
    evaluator = mkEvaluator flake "nixosConfigurations.${name}.config";
  };
in
{
  programs = {
    optnix = {
      enable = true;
      package = pkgs.optnix;

      settings = {
        min_score = 3;

        scopes = {
          "flake-parts" = mkFlakePartsScope configFlake;
        }
        // mergeAttrsList [
          (genAttrs' self'.debug.systems (
            x: nameValuePair "flake-parts.${x}" (mkFlakePartsPerSystemScope configFlake x)
          ))
          (genAttrs (attrNames self'.homeConfigurations) (mkHomeManagerScope configFlake))
          (genAttrs (attrNames self'.nixosConfigurations) (mkNixosScope configFlake))
        ];
      };
    };
  };
}
