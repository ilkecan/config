# Changes OpenPGP public keys by running gpg in a throwaway GnuPG home, since
# Home Manager makes the keyring in $GNUPGHOME read-only. gpg imports the
# public keys to change there and takes the secret keys and configuration files
# from $GNUPGHOME. The changed public keys are exported back to where they were
# read from.
#
# Merging certifications that others made on your public key is left out. It
# would import their certified copies together with your public key and export
# the result over it.

def read-keys [public_keys: path]: nothing -> table<type: string, validity: string, fingerprint: string> {
    gpg --show-keys --with-colons $public_keys
    | lines
    | where $it =~ '^(pub|sub|fpr):'
    | each { split row ':' }
    | chunks 2
    | each {|pair|
        {
            type: $pair.0.0
            validity: $pair.0.1
            fingerprint: $pair.1.9
        }
    }
}

def with-temporary-home [public_keys: list<path>, action: closure]: nothing -> nothing {
    let home = mktemp --directory --tmpdir-path $env.XDG_RUNTIME_DIR gnupg.XXXXXXXX
    try {
        cp --recursive ($env.GNUPGHOME | path join private-keys-v1.d) $home
        cp ($env.GNUPGHOME | path join gpg.conf) ($env.GNUPGHOME | path join gpg-agent.conf) $home
        gpg --homedir $home --quiet --import ...$public_keys
        do $action $home
    } finally {
        gpgconf --homedir $home --kill gpg-agent
        gpgconf --homedir $home --remove-socketdir
        rm --recursive $home
    }
}

# Renews or certifies OpenPGP keys.
def main []: nothing -> string {
    help main
}

# Sets the expiry of your key and its non-revoked subkeys.
def "main renew" [
    expire: string = "1y" # as `gpg --quick-set-expire` takes it
]: nothing -> nothing {
    let public_key = $env.GPG_KEYS_PUBLIC_KEY
    let keys = read-keys $public_key
    let primary = $keys | where type == "pub" | get fingerprint.0
    # Subkeys are listed by fingerprint because passing `*` skips expired ones.
    # Revoked subkeys are left out because gpg fails on them.
    let subkeys = $keys | where type == "sub" and validity != "r" | get fingerprint

    with-temporary-home [$public_key] {|home|
        # gpg don't touch the primary key when the subkeys are also given.
        gpg --homedir $home --quick-set-expire $primary $expire
        gpg --homedir $home --quick-set-expire $primary $expire ...$subkeys
        gpg --homedir $home --armor --yes --output $public_key --export $primary
    }

    gpg --show-keys $public_key
}

# Certifies every user ID of their public keys with your key.
def "main certify" [
    their_public_keys: path # to certify
]: nothing -> nothing {
    gpg --show-keys $their_public_keys
    if (input "Have you compared these fingerprints with their owners? [y/N] ") != "y" {
        return
    }

    let fingerprints = read-keys $their_public_keys | where type == "pub" | get fingerprint

    with-temporary-home [$env.GPG_KEYS_PUBLIC_KEY $their_public_keys] {|home|
        for fingerprint in $fingerprints {
            gpg --homedir $home --quick-sign-key $fingerprint
        }
        gpg --homedir $home --armor --yes --output $their_public_keys --export ...$fingerprints
    }
}
