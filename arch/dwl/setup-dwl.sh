#!/usr/bin/env bash
set -euo pipefail

DWL_DIR="${HOME}/.local/src/dwl"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

DWL_URL="https://codeberg.org/dwl/dwl/releases/download/v0.9/dwl-v0.9.tar.gz"
PATCHES_REPO="https://codeberg.org/dwl/dwl-patches.git"

mkdir -p "$DWL_DIR"
curl -fsSL "$DWL_URL" -o "$TMP_DIR/dwl-v0.9.tar.gz"
tar -xzf "$TMP_DIR/dwl-v0.9.tar.gz" -C "$DWL_DIR" --strip-components=1

git clone --depth 1 "$PATCHES_REPO" "$TMP_DIR/dwl-patches"

cd "$DWL_DIR"
patch -p1 < "$TMP_DIR/dwl-patches/patches/ipc/ipc.patch"
patch -p1 < "$TMP_DIR/dwl-patches/patches/pertag/pertag.patch"
patch -p1 < "$TMP_DIR/dwl-patches/patches/ipc/ipcpertag.patch"

# Apply gaps.patch to dwl.c (adjusting struct Monitor context for pertag.patch)
sed '/^@@ -199,6/,/^@@/{s/^ \tconst Layout \*lt\[2\];/ \tPertag *pertag;/}' \
    "$TMP_DIR/dwl-patches/patches/gaps/gaps.patch" | patch -p1 --no-backup-if-mismatch -r /dev/null || true
git checkout -- config.def.h 2>/dev/null || true

# Default cursor Sweet 16
sed -i 's/cursor_mgr = wlr_xcursor_manager_create(NULL, 24);/setenv("XCURSOR_THEME", "Sweet", 0);\n\tsetenv("XCURSOR_SIZE", "16", 0);\n\tcursor_mgr = wlr_xcursor_manager_create(NULL, 16);/; /setenv("XCURSOR_SIZE", "24", 1);/d' dwl.c

cp -f "$SCRIPT_DIR/config.mk" "$DWL_DIR/config.mk"
cp -f "$SCRIPT_DIR/config.h" "$DWL_DIR/config.h"
cp -f "$SCRIPT_DIR/../misc/dwl.desktop" "$DWL_DIR/dwl.desktop"

if pkg-config --exists wlroots-0.20; then
    make clean && make
    echo "dwl built at $DWL_DIR/dwl"
else
    echo "wlroots-0.20 not found via pkg-config; source prepared in $DWL_DIR (run 'make clean && make' after installing wlroots0.20)."
fi
