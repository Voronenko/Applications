#!/usr/bin/env bash
APP_NAME="T3 Code"
FILE_PATTERN="T3-Code*x86_64.AppImage"
REPO="pingdotgg/t3code"

extract_version() {
    local base
    base=$(basename "$1")
    # ponytail: 0.1.13+ ships unversioned "T3-Code-x86_64.AppImage" and stores
    # no version in the filename -- ask the AppImage itself for its version.
    if [[ "$base" == T3-Code-x86_64.AppImage ]]; then
        local v
        v=$(timeout 15 "$1" --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)
        if [ -n "$v" ]; then
            echo "$v"
            return
        fi
        echo ""
        return
    fi
    echo "$base" | sed -E 's/T3-Code-([0-9.]+)-x86_64\.AppImage/\1/'
}

# Nightlies are flagged prerelease on GitHub, so /releases/latest returns the
# newest stable tag. Latest STABLE tag is passed explicitly so frequent nightly
# prereleases never crowd the lookup, even if upstream ships nightly AppImages.
get_latest_version() {
    github_latest_stable_with_asset "$REPO" "^T3-Code-x86_64\\.AppImage$"
}

get_download_url() {
    local tag="${1:-$(github_latest "$REPO")}"
    github_download_url "$REPO" "$tag" "^T3-Code-x86_64\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
