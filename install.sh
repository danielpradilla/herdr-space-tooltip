#!/bin/sh
set -eu
cd "$(dirname "$0")"
mods="${HERDR_APP_HOME:-$HOME/.config/herdr-app}/mods"
mkdir -p "$mods"
src="$mods/sheet-side"
dest="$mods/space-tooltip"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
work="$tmp/space-tooltip"
mkdir "$work"
(cd "$src" && cp main.js spaces.js agents.js menus.js sidebar.js "$work/")
cp mod.json  "$work/"
(cd "$work" && patch -f -F 0 -p1) < mod.patch
herdr-app check "$work"
mkdir "$dest"
cp "$work"/* "$dest/"
