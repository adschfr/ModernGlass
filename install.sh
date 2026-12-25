#!/bin/sh
# Copies ModernGlass into your mpv folder. Files it would replace are saved first.
set -eu
src=$(cd "$(dirname "$0")" && pwd)
dst=${MPV_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}/mpv}
backup="$dst/backup-$(date +%Y%m%d-%H%M%S)"

put() {  # file, folder in the mpv folder
    to="$dst/$2/$(basename "$1")"
    cmp -s "$src/$1" "$to" && return 0
    if [ -e "$to" ]; then
        mkdir -p "$backup/$2"
        cp -p "$to" "$backup/$2/"
    fi
    mkdir -p "$dst/$2"
    cp "$src/$1" "$to"
}

put modernz.lua scripts
put thumbz.lua scripts
put fonts/Inter-Medium.ttf fonts
put fonts/Inter-SemiBold.ttf fonts
put extras/locale/modernz-locale.json script-opts

# your own settings are never replaced
for conf in modernz.conf thumbz.conf; do
    [ -e "$dst/script-opts/$conf" ] || put "$conf" script-opts
done
if [ -e "$dst/mpv.conf" ]; then
    cmp -s "$src/mpv.conf" "$dst/mpv.conf" || echo "Kept your mpv.conf. Add what you need from: $src/mpv.conf"
else
    put mpv.conf .
fi

[ ! -d "$backup" ] || echo "Replaced files are saved in: $backup"
echo "Done. Restart mpv."
