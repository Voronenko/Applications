#!/usr/bin/env bash
APP_NAME="Nextcloud"
FILE_PATTERN="Nextcloud-*.AppImage"
# nextcloud/desktop publishes no GitHub release assets; builds live on the
# official download server as a plain directory listing (same web-scraper
# approach as zcode.sh).
NC_BASE="https://download.nextcloud.com/desktop/releases/Linux"

extract_version() {
    basename "$1" | sed -E 's/Nextcloud-([0-9.]+)-x86_64.*\.AppImage/\1/'
}

get_latest_version() {
    # The -x86_64.AppImage lookahead skips -rc builds (e.g. 3.2.0-rc1), which
    # carry an extra suffix between the version and the arch.
    curl -sL "$NC_BASE/" | \
        grep -oP 'Nextcloud-\K[0-9]+\.[0-9]+\.[0-9]+(?=-x86_64\.AppImage")' | \
        sort -Vu | \
        tail -1
}

get_download_url() {
    echo "$NC_BASE/Nextcloud-$1-x86_64.AppImage"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
