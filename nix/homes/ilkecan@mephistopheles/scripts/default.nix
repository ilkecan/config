{
  config,
  host,
  pkgs,
  user,
  ...
}:

let
  inherit (pkgs)
    callPackage
    ;
in
{
  home.packages = [
    (callPackage ./find-misconfigured-thumbnailers/package.nix { })
    (callPackage ./format-subtitle/package.nix { })
    (callPackage ./gpg-keys/package.nix {
      gnupg = config.programs.gpg.package;
      publicKey = "${config.home.homeDirectory}/${user.configFlake}/nix/homes/${user.name}@${host.name}/security/gpg/ilkecan.asc";
    })
  ];
}
