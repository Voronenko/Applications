#!/usr/bin/env bash
APP_NAME="OpenRA: Tiberian Dawn"
FILE_PATTERN="OpenRA-Tiberian-Dawn-*.AppImage"
REPO="OpenRA/OpenRA"
ASSET_FILTER="^OpenRA-Tiberian-Dawn-x86_64\\.AppImage$"

# OpenRA AppImages carry no version in the filename -- the engine prints it
# (e.g. "Engine version is release-20231010", matching the GitHub tag).
extract_version() {
    timeout 30 "$1" --version 2>/dev/null | sed -nE 's/.*Engine version is ([^ ]+).*/\1/p' | head -1
}

get_latest_version() {
    github_latest_stable_with_asset "$REPO" "$ASSET_FILTER" 10
}

get_download_url() {
    github_download_url "$REPO" "$1" "$ASSET_FILTER"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
