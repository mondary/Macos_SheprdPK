#!/bin/sh
# Link the checked-out profiles without replacing anything already installed.
# .local/config-gpui.local.toml is optional and must stay out of Git.
set -eu

patch_dir=$(CDPATH= cd -P -- "$(dirname -- "$0")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}

link() {
    source=$1
    dest=$2
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$source" ]; then
        return
    fi
    if [ -e "$dest" ] || [ -L "$dest" ]; then
        printf 'Refusing to replace %s; back it up first.\n' "$dest" >&2
        exit 1
    fi
    mkdir -p -- "$(dirname -- "$dest")"
    ln -s -- "$source" "$dest"
    printf '%s -> %s\n' "$dest" "$source"
}

# The old profile was linked into Sheprd's official Moonframe directory.
# Preserve that exact symlink as an archive, so the official app loads its
# own built-in layout rather than the PK customizations.
legacy_sheprd="$HOME/.config/sheprd"
legacy_backup="$HOME/.config/sheprd-pk-legacy"
if [ -L "$legacy_sheprd" ] && [ "$(readlink "$legacy_sheprd")" = "$patch_dir/sheprd" ]; then
    if [ -e "$legacy_backup" ] || [ -L "$legacy_backup" ]; then
        printf 'Refusing to replace %s; the old PK profile is still available at %s.\n' "$legacy_sheprd" "$legacy_backup" >&2
        exit 1
    fi
    mv -- "$legacy_sheprd" "$legacy_backup"
    printf 'Preserved legacy PK profile at %s; the official Sheprd profile is now vanilla.\n' "$legacy_backup"
fi
link "$patch_dir/sheprd-moonframe" "$config_dir/sheprd-moonframe"
if [ -f "$patch_dir/.local/config-gpui.local.toml" ]; then
    mkdir -p -- "$config_dir/herdr"
    official_local="$config_dir/herdr/config-gpui.local.toml"
    legacy_local="$config_dir/herdr/config-gpui-official-legacy.local.toml"
    if [ -L "$official_local" ] && [ "$(readlink "$official_local")" = "$patch_dir/.local/config-gpui.local.toml" ]; then
        if [ -e "$legacy_local" ] || [ -L "$legacy_local" ]; then
            printf 'Refusing to replace %s; the old local settings are still available at %s.\n' "$official_local" "$legacy_local" >&2
            exit 1
        fi
        mv -- "$official_local" "$legacy_local"
        printf 'Preserved PK settings for rollback at %s.\n' "$legacy_local"
    fi
    link "$patch_dir/.local/config-gpui.local.toml" "$config_dir/herdr/config-gpui-pk.local.toml"
fi
