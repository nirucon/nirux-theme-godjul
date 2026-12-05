#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
replace=
case "${1:-}" in
  --replace) replace=--replace ;;
  '') ;;
  *) printf 'Usage: install.sh [--replace]\n' >&2; exit 2 ;;
esac
NIRUCTL=$(command -v niructl 2>/dev/null || :)
[ -n "$NIRUCTL" ] || [ ! -x "$HOME/.local/bin/niructl" ] || NIRUCTL="$HOME/.local/bin/niructl"
[ -n "$NIRUCTL" ] || [ ! -x "$HOME/.local/share/nirux/current/bin/niructl" ] || NIRUCTL="$HOME/.local/share/nirux/current/bin/niructl"
[ -n "$NIRUCTL" ] || {
  printf 'niructl is required. Install NIRUX first.\n' >&2
  exit 1
}
"$NIRUCTL" theme-import "$here/themes/godjul.toml" \
  --id godjul \
  --wallpaper "$here/wallpapers/nirux-wallpaper-godjul-4k.png" $replace
# The 21:9 picture for ultrawide screens goes next to the theme wallpaper.
wide_dir="$HOME/Pictures/Wallpapers/NIRU"
mkdir -p "$wide_dir"
cp -f "$here/wallpapers/nirux-wallpaper-godjul-ultrawide-4k.png" "$wide_dir/"
printf 'Installed God Jul. Select it with: niructl theme godjul\n'
printf 'Ultrawide picture: %s/nirux-wallpaper-godjul-ultrawide-4k.png\n' "$wide_dir"
