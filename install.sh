#!/bin/sh
# Install lid so one account can turn Mac sleep off and on without a password.
set -eu

if [ "$(id -u)" -ne 0 ]; then
  echo "Run: sudo ./install.sh" >&2
  exit 1
fi

ROOT="$(CDPATH= cd -- "$(dirname "$0")" && pwd)"
SRC="$ROOT/lid-awake"
DST="/usr/local/bin/lid-awake"
LINK="/usr/local/bin/lid"
SUDOERS="/etc/sudoers.d/lidawake"
USER_NAME="${SUDO_USER:-}"

if [ -z "$USER_NAME" ] || [ "$USER_NAME" = "root" ]; then
  echo "Run sudo ./install.sh from the account that should use lid." >&2
  exit 1
fi

case "$USER_NAME" in
  *[!A-Za-z0-9._-]*)
    echo "Username is not safe to write into sudoers: $USER_NAME" >&2
    exit 1
    ;;
esac

if [ ! -f "$SRC" ]; then
  echo "Missing $SRC" >&2
  exit 1
fi

install -o root -g wheel -m 755 "$SRC" "$DST"
ln -sfn "$DST" "$LINK"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
printf '%s ALL=(root) NOPASSWD: %s on, %s off, %s status, %s toggle\n' \
  "$USER_NAME" "$DST" "$DST" "$DST" "$DST" > "$tmp"
visudo -cf "$tmp" >/dev/null
install -o root -g wheel -m 440 "$tmp" "$SUDOERS"

echo "Installed. Try: lid status"
