#!/usr/bin/env bash
APP_NAME="T3 Code"
FILE_PATTERN="T3-Code-*-x86_64.AppImage"
REPO="pingdotgg/t3code"

extract_version() {
    basename "$1" | sed -E 's/T3-Code-([0-9.]+)-x86_64\.AppImage/\1/'
}

# Nightlies are flagged prerelease on GitHub, so /releases/latest returns the
# newest stable tag. The asset filter below still excludes arm64/nightly assets.
get_latest_version() {
    github_latest "$REPO"
}

get_download_url() {
    github_download_url "$REPO" "$1" "^T3-Code-[0-9.]+-x86_64\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
