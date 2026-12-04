#!/usr/bin/env bash
APP_NAME="Orca"
FILE_PATTERN="orca-linux.AppImage"
REPO="stablyai/orca"

# orca-linux.AppImage carries no version in its filename, so read it from
# package.json inside the bundled app.asar (same approach as redis-insight.sh).
# Only resources/app.asar is extracted (fast); the .AppImage stays untouched.
extract_version() {
    local filepath="$1"
    local tmpdir
    tmpdir=$(mktemp -d)
    (
        cd "$tmpdir"
        "$filepath" --appimage-extract resources/app.asar >/dev/null 2>&1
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
    fi
    rm -rf "$tmpdir"
    echo "$version"
}

get_latest_version() {
    github_latest_with_asset "$REPO" "^orca-linux\\.AppImage$" 3
}

get_download_url() {
    # ponytail: anchored exact match so orca-linux-arm64.AppImage is never
    # picked on x86_64 hosts (same class of bug as the redis-insight arm64 one).
    github_download_url "$REPO" "$1" "^orca-linux\\.AppImage$"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../lib/common.sh"
run_updater
