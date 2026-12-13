const update_available_exit_code = 100

def child [tag: string]: record -> record {
    $in.content | where tag == $tag | first
}

def text []: record -> string {
    $in.content | first | get content
}

def fetch-xml []: string -> record {
    http get --raw $in | from xml
}

def version-number []: string -> int {
    let parts = $in | split row "." | into int
    $parts.0 * 1000 + $parts.1
}

# Check Lenovo's update catalog for a newer BIOS than the installed one.
#
# Exits with 100 when an update is available.
def main []: nothing -> nothing {
    let machine_type = open /sys/class/dmi/id/product_name | str substring 0..3
    let installed = (
        open /sys/class/dmi/id/bios_version
        | parse --regex '\((?<version>\d+\.\d+)'
        | get 0.version
    )

    let descriptor_url = (
        $"https://download.lenovo.com/catalog/($machine_type)_Win11.xml"
        | fetch-xml
        | get content
        | where tag == package
        | where { ($in | child category | text) == "BIOS UEFI" }
        | first
        | child location
        | text
    )
    let descriptor = $descriptor_url | fetch-xml
    let latest = $descriptor.attributes.version
    let readme = $descriptor | child Files | child Readme | child File | child Name | text

    if ($latest | version-number) > ($installed | version-number) {
        print $"BIOS ($latest) is available \(installed: ($installed)\): ($descriptor_url | path dirname)/($readme)"
        exit $update_available_exit_code
    }

    print $"BIOS ($installed) is up to date."
}
