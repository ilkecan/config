{
  config,
  lib,
  self,
  withSystem,
  ...
}:

let
  inherit (lib)
    evalModules
    filterAttrs
    hasSuffix
    mapAttrs
    mapAttrs'
    nameValuePair
    readDir
    readFile
    removeSuffix
    ;

  readRecord =
    class: path: specialArgs:
    (evalModules {
      inherit class specialArgs;
      modules = [
        config.flake.modules.${class}.default
        {
          _file = path;
          config = fromTOML (readFile path);
        }
      ];
    }).config;

  tomlFiles =
    dir:
    mapAttrs' (file: _: nameValuePair (removeSuffix ".toml" file) "${dir}/${file}") (
      filterAttrs (file: type: type == "regular" && hasSuffix ".toml" file) (readDir dir)
    );

  readRecords =
    class: dir:
    mapAttrs (name: path: {
      meta = (readRecord class path { }).meta;
      data =
        system:
        withSystem system (
          { pkgs, ... }: (readRecord class path { inherit pkgs; }).data // { inherit name; }
        );
    }) (tomlFiles dir);
in
{
  _module.args.records = {
    hosts = readRecords "hostRecord" "${self}/nix/hosts";
    users = readRecords "userRecord" "${self}/nix/users";
  };
}
