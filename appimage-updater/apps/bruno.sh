#!/usr/bin/env bash
APP_NAME="Bruno"
FILE_PATTERN="bruno_*_x86_64_linux.AppImage"
REPO="usebruno/bruno"

extract_version() {
    basename "$1" | sed -E 's/bruno_([0-9.]+)_x86_64_linux\.AppImage/\1/'
}

get_latest_version() {
    github_latest_with_asset "$REPO" "^bruno_[0-9.]+_x86_64_linux\\.AppImage$" 3
}

get_download_url() {
    github_download_url "$REPO" "$1" "^bruno_[0-9.]+_x86_64_linux\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
