{
  config,
  lib,
  self,
  withSystem,
  ...
}:

let
  readRecord =
    class: path: specialArgs:
    (lib.evalModules {
      inherit class specialArgs;
      modules = [
        config.flake.modules.${class}.default
        {
          _file = path;
          config = fromTOML (lib.readFile path);
        }
      ];
    }).config;

  tomlFiles =
    dir:
    lib.mapAttrs' (file: _: lib.nameValuePair (lib.removeSuffix ".toml" file) "${dir}/${file}") (
      lib.filterAttrs (file: type: type == "regular" && lib.hasSuffix ".toml" file) (lib.readDir dir)
    );

  readRecords =
    class: dir:
    lib.mapAttrs (name: path: {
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
