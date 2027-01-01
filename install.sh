#!/bin/sh
# Installs Corvio DJ on a Raspberry Pi, for this user only.
#   sh install.sh            install, or update
#   sh install.sh --start    also open it when the desktop starts
#   sh install.sh --remove   take it away again; songs and library stay
set -eu

from="https://github.com/corvio-music/corvio-pi/releases/latest/download"
file="corvio-dj-pi-arm64.tar.gz"
home="$HOME/.local/opt/corvio-dj"
menu="$HOME/.local/share/applications/corvio-dj.desktop"
auto="$HOME/.config/autostart/corvio-dj.desktop"

say() { printf '%s\n' "$*"; }
stop() { say "$*" >&2; exit 1; }

start=no
case "${1:-}" in
  "") ;;
  --start) start=yes ;;
  --remove)
    rm -rf "$home"
    rm -f "$menu" "$auto"
    say "Corvio DJ is removed. Your songs and your library were not touched."
    exit 0 ;;
  *) stop "Not known: $1. Use --start or --remove." ;;
esac

[ "$(id -u)" -ne 0 ] || stop "Run it without sudo. It asks when it needs to."
[ "$(dpkg --print-architecture 2>/dev/null)" = arm64 ] ||
  stop "This needs the 64-bit Raspberry Pi OS (arm64)."
# shellcheck source=/dev/null
version=$(. /etc/os-release && say "${VERSION_ID:-0}")
[ "${version%%.*}" -ge 13 ] 2>/dev/null ||
  stop "This needs Raspberry Pi OS based on Debian 13 (Trixie) or newer."

say "Libraries for sound and pictures"
sudo apt-get update
sudo apt-get install -y ca-certificates curl libasound2t64 libxkbcommon0 \
  libxkbcommon-x11-0 libwayland-client0 mesa-vulkan-drivers xdg-desktop-portal

temp=$(mktemp -d)
trap 'rm -rf "$temp"' EXIT
say "Corvio DJ"
curl -fL --retry 3 -o "$temp/$file" "$from/$file" ||
  stop "The download did not work. Is there a release yet? $from"
curl -fsSL --retry 3 -o "$temp/$file.sha256" "$from/$file.sha256"
(cd "$temp" && sha256sum -c "$file.sha256") || stop "The download is damaged. Nothing was installed."

mkdir -p "$temp/new" "$(dirname "$home")" "$(dirname "$menu")"
tar -C "$temp/new" -xzf "$temp/$file"
[ -x "$temp/new/corvio-dj" ] || stop "The download is not complete. Nothing was installed."
rm -rf "$home"
mv "$temp/new" "$home"

cat > "$menu" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Corvio DJ
Exec="$home/corvio-dj"
Icon=$home/icon.png
Categories=AudioVideo;Audio;
DESKTOP
if [ "$start" = yes ]; then
  mkdir -p "$(dirname "$auto")"
  cp "$menu" "$auto"
fi
say "Done. Corvio DJ is in the menu, under Sound & Video."
