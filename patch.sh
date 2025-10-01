#!/usr/bin/env sh

set -e pipefail

SCRIPT_DIR="$(readlink -f "$0")"
SCRIPT_DIR="${SCRIPT_DIR%/*}"
PATCH_DIR="$SCRIPT_DIR/patches"
SRC="$SCRIPT_DIR/src"
PATCHED="$SCRIPT_DIR/patched"

mkdir -p "$PATCHED"
rm -fr "${PATCHED:?}"/*
cp -r "$SRC"/* "$PATCHED"
cd "$PATCHED"

for patch in \
    slock-user-1.5.diff \
    slock-quickcancel-1.4.diff \
    slock-foreground-and-background-20210611-35633d4.diff \
    slock-mediakeys-1.4.diff \
    slock-xresources-20191126-53e56c7.diff \
    slock-capscolor-20220921-35633d4.diff \
    slock-pam_auth-20190207-35633d4.diff \

do
    echo "Applying $patch"
    patch -p1 <"$PATCH_DIR/$patch"
done

[ -e "$SCRIPT_DIR/config.mk" ] && cp "$SCRIPT_DIR/config.mk" "$PATCHED"
[ -e "$SCRIPT_DIR/config.h" ] && cp "$SCRIPT_DIR/config.h" "$PATCHED"
