#!/bin/bash
# Install a rebuilt GUI and its companions without changing the app identity.
set -euo pipefail
umask 077

patch_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
build=${1:-"$patch_dir/../vendor/target/release/sheprd"}
build_dir=$(dirname -- "$build")
nearby=${2:-"$build_dir/sheprd-nearby"}
companions=(acp automate nearby remote-control)
identity=${SHEPRDPK_SIGN_IDENTITY:-Apple Development}
app="$HOME/Applications/SheprdPK.app"
bin="$app/Contents/MacOS/sheprd"
backups="$HOME/Library/Application Support/SheprdPK/Backups"
version=$(awk '/^## \[[0-9]+\.[0-9][0-9]\.[0-9]+\] - / { sub(/^## \[/, ""); sub(/\].*$/, ""); print; exit }' "$patch_dir/../CHANGELOG.md")
[[ -n "$version" ]] || { echo 'No CalVer in CHANGELOG.md.' >&2; exit 1; }

[[ -x "$build" && -x "$bin" && "$identity" != - ]] || {
    echo 'Expected an installed SheprdPK.app, a rebuilt sheprd and an Apple signing identity.' >&2
    exit 1
}
core="$build_dir/herdr-core"
core_licenses="$build_dir/herdr-core-licenses.txt"
[[ -x "$core" && -s "$core_licenses" ]] || {
    echo "Missing $core or $core_licenses; run scripts/release/fetch-herdr-core.py into $build_dir first." >&2
    exit 1
}
for companion in "${companions[@]}"; do
    source_bin="$build_dir/sheprd-$companion"
    if [[ "$companion" == nearby ]]; then source_bin=$nearby; fi
    [[ -f "$source_bin" && -x "$source_bin" ]] || {
        printf 'Missing rebuilt companion: %s\n' "$source_bin" >&2
        exit 1
    }
done

stage=$(mktemp -d "$HOME/Applications/.sheprdpk-update.XXXXXX")
trap 'rm -rf -- "$stage"' EXIT
candidate="$stage/SheprdPK.app"
ditto "$app" "$candidate"
install -m 755 "$build" "$candidate/Contents/MacOS/sheprd"
for companion in "${companions[@]}"; do
    source_bin="$build_dir/sheprd-$companion"
    if [[ "$companion" == nearby ]]; then source_bin=$nearby; fi
    primary="$candidate/Contents/MacOS/sheprd-$companion"
    legacy="$candidate/Contents/MacOS/herdr-$companion"
    # Replace in the staging bundle, even if a previous build used links.
    rm -f -- "$primary" "$legacy"
    install -m 755 "$source_bin" "$primary"
    codesign --force --sign "$identity" --timestamp=none "$primary"
    install -m 755 "$primary" "$legacy"
done
# Herdr 2's daemon is pinned with the build, like the other companions.
rm -f -- "$candidate/Contents/MacOS/herdr-core" "$candidate/Contents/MacOS/sheprd-core"
install -m 755 "$core" "$candidate/Contents/MacOS/herdr-core"
codesign --force --sign "$identity" --timestamp=none "$candidate/Contents/MacOS/herdr-core"
install -m 644 "$core_licenses" "$candidate/Contents/Resources/HERDR-CORE-LICENSES.txt"
plutil -replace CFBundleShortVersionString -string "$version" "$candidate/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$version" "$candidate/Contents/Info.plist"
codesign --force --sign "$identity" --timestamp=none "$candidate"
codesign --verify --deep --strict "$candidate"

requirement() {
    codesign -d -r- "$1" 2>&1 | awk '/^designated => / { sub(/^designated => /, ""); print }'
}
old_requirement=$(requirement "$app")
new_requirement=$(requirement "$candidate")
[[ "$new_requirement" == *'anchor apple generic'* ]] || {
    echo 'The new app must have a stable Apple signing requirement.' >&2
    exit 1
}
if [[ -n "$old_requirement" ]]; then
    codesign --verify -R "=$old_requirement" "$candidate"
fi

owns_pid() {
    [[ "$1" =~ ^[0-9]+$ ]] &&
        /usr/sbin/lsof -a -p "$1" -d txt -Fn 2>/dev/null | /usr/bin/grep -Fxq "n$bin"
}
before=$("$bin" status --json) || [[ $? == 3 ]]
old_pid=$(jq -r '.pid // empty' <<<"$before")
if [[ -n "$old_pid" ]] && ! owns_pid "$old_pid"; then
    # 2026.11.09 still used the official instance's control socket.
    if /usr/bin/pgrep -f -x -- "$bin" >/dev/null; then
        printf 'The PK GUI is running but does not own its control socket; quit SheprdPK first.\n' >&2
        exit 1
    fi
    printf 'Another Sheprd GUI owns the saved tabs. Quit that GUI before updating SheprdPK.\n' >&2
    exit 1
fi
mkdir -p "$backups"
backup=$(mktemp -d "$backups/update.XXXXXX")/SheprdPK.bundle-backup
if [[ -n "$old_pid" ]]; then
    "$bin" app quit
    for ((i = 0; i < 40; i++)); do
        if ! kill -0 "$old_pid" 2>/dev/null; then break; fi
        sleep 0.2
    done
    if kill -0 "$old_pid" 2>/dev/null; then
        echo 'SheprdPK did not quit; it has not been replaced.' >&2
        exit 1
    fi
fi

mv "$app" "$backup"
if ! mv "$candidate" "$app"; then
    mv "$backup" "$app"
    open -a "$app"
    exit 1
fi
printf 'Previous app saved at %s\n' "$backup"
open -a "$app"

for ((i = 0; i < 80; i++)); do
    if running=$("$bin" status --json) && jq -e --arg old "$old_pid" '.pid and (.pid | tostring) != $old and (.windows | length > 0)' >/dev/null <<<"$running" && owns_pid "$(jq -r .pid <<<"$running")"; then
        # Remote control is shared with the official install. Don't restart
        # its helper while the official GUI is open for side-by-side use.
        if ! /usr/bin/pgrep -f -x -- "/Applications/Sheprd.app/Contents/MacOS/sheprd" >/dev/null; then
            remote=$("$bin" remote status --json)
            if jq -e '.enabled' >/dev/null <<<"$remote"; then
                # Moving the bundle doesn't stop a running helper in the old copy.
                "$bin" remote restart
            fi
        else
            printf 'Official Sheprd is open; leaving its shared remote-control daemon untouched.\n'
        fi
        "$patch_dir/clean-builds.sh" incremental || true
        exit 0
    fi
    sleep 0.25
done
echo 'SheprdPK did not report a running window after the update.' >&2
exit 1
