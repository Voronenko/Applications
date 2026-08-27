#!/usr/bin/env bash
APP_NAME="Redis Insight"
FILE_PATTERN="Redis-Insight-linux-x86_64.AppImage"
REPO="RedisInsight/RedisInsight"

extract_version() {
    local filepath="$1"
    local tmpdir
    tmpdir=$(mktemp -d)
    (
        cd "$tmpdir"
        "$filepath" --appimage-extract >/dev/null 2>&1
    ) || true
    local version=""
    local asar="$tmpdir/squashfs-root/resources/app.asar"
    if [ -f "$asar" ]; then
        version=$(python3 - "$asar" 2>/dev/null <<'PY'
import sys, struct, json
path = sys.argv[1]
try:
    with open(path, 'rb') as f:
        raw8 = f.read(8)
        if len(raw8) < 8:
            sys.exit(1)
        header_size = struct.unpack('<I', raw8[4:8])[0]
        header_buf = f.read(header_size)
        idx = header_buf.find(b'{')
        if idx == -1:
            sys.exit(1)
        dec = json.JSONDecoder()
        obj, _ = dec.raw_decode(header_buf[idx:].decode('utf-8'))
        pkg = obj.get('files', {}).get('package.json')
        if not pkg:
            sys.exit(1)
        off = int(pkg['offset'])
        size = int(pkg['size'])
        f.seek(8 + header_size + off)
        data = f.read(size)
        pj = json.loads(data)
        v = pj.get('version', '')
        if v:
            print(v)
        else:
            sys.exit(1)
except Exception:
    sys.exit(1)
PY
)
        if [ -z "$version" ]; then
            version=$(strings "$asar" 2>/dev/null | grep -m1 -E 'appVersion: "[0-9][^"]*"' | sed -E 's/.*appVersion: "([^"]+)".*/\1/')
        fi
        if [ -z "$version" ]; then
            version=$(grep -a -o -m1 'appVersion: "[0-9][^"]*"' "$asar" 2>/dev/null | sed -E 's/.*appVersion: "([^"]+)".*/\1/')
        fi
    fi
    rm -rf "$tmpdir"
    echo "$version"
}

get_latest_version() {
    github_latest_with_asset "$REPO" "linux-x86_64.*AppImage" 3
}

get_download_url() {
    # ponytail: RedisInsight's release asset list orders "linux-arm64.AppImage"
    # BEFORE "linux-x86_64.AppImage"; the generic "linux.*AppImage" filter +
    # head -1 in github_download_url picked the ARM64 build on x86_64 hosts
    # (confirmed: Redis-Insight-linux-arm64.AppImage got installed). Pin x86_64.
    github_download_url "$REPO" "$1" "linux-x86_64.*AppImage"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
