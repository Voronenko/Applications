#!/usr/bin/env bash
APP_NAME="Strata"
FILE_PATTERN="Strata-*.AppImage"
REPO="Niko1221/Strata"

extract_version() {
    basename "$1" | sed -E 's/Strata-([0-9.]+)-linux-x86_64\.AppImage/\1/'
}

get_latest_version() {
    github_latest_with_asset "$REPO" "^Strata-[0-9.]+-linux-x86_64\\.AppImage$" 3
}

get_download_url() {
    github_download_url "$REPO" "$1" "^Strata-[0-9.]+-linux-x86_64\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
