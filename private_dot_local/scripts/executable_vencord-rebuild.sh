#!/usr/bin/env bash
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"

VENCORD_DIR="$HOME/git/Vencord"
PLUGIN_DIR="$VENCORD_DIR/src/userplugins/blockQuests"
TARGET_DIR="$HOME/git/Vencord/dist-active"
STAMP_FILE="$HOME/.local/state/vencord-rebuild.last"
MAX_AGE=$((7 * 24 * 60 * 60))

FORCE=0
if [[ "${1:-}" == "--force" ]]; then
    FORCE=1
fi

if [[ "$FORCE" -eq 0 && -d "$TARGET_DIR" && -f "$STAMP_FILE" ]]; then
    last_run=$(cat "$STAMP_FILE" 2>/dev/null || echo 0)
    now=$(date +%s)
    if (( now - last_run < MAX_AGE )); then
        exit 0
    fi
fi

cd "$VENCORD_DIR"
old_vc=$(git rev-parse HEAD)
old_pl=$(git -C "$PLUGIN_DIR" rev-parse HEAD)

git pull --ff-only
git -C "$PLUGIN_DIR" pull --ff-only

new_vc=$(git rev-parse HEAD)
new_pl=$(git -C "$PLUGIN_DIR" rev-parse HEAD)

if [[ "$FORCE" -eq 0 && "$old_vc" == "$new_vc" && "$old_pl" == "$new_pl" && -d "$TARGET_DIR" ]]; then
    mkdir -p "$(dirname "$STAMP_FILE")"
    date +%s > "$STAMP_FILE"
    exit 0
fi

pnpm install --frozen-lockfile
pnpm test:ts
pnpm build

tmp_dir="${TARGET_DIR}.new"
rm -rf "$tmp_dir"
cp -a "$VENCORD_DIR/dist" "$tmp_dir"
rm -rf "${TARGET_DIR}.old"
[[ -d "$TARGET_DIR" ]] && mv "$TARGET_DIR" "${TARGET_DIR}.old"
mv "$tmp_dir" "$TARGET_DIR"
rm -rf "${TARGET_DIR}.old"

mkdir -p "$(dirname "$STAMP_FILE")"
date +%s > "$STAMP_FILE"
