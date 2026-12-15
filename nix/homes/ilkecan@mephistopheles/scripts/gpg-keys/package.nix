{
  gnupg,
  lib,
  publicKey,
  writers,
}:

writers.writeNuBin "gpg-keys.nu" {
  makeWrapperArgs = [
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [ gnupg ])
    "--set"
    "GPG_KEYS_PUBLIC_KEY"
    publicKey
  ];
} ./script.nu
