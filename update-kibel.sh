#!/usr/bin/env bash
# Copies the current web build of Kibel into kibel/play/. Build it first: npm run all in the game's folder.
# Usage: ./update-kibel.sh [path to the game project]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="${1:-$here/../pociag}/build/web"
for f in index.html index.js index.wasm index.pck licenses.txt; do
  [ -s "$src/$f" ] || { echo "Missing $src/$f - build the game first" >&2; exit 1; }
done
rm -rf "$here/kibel/play"
cp -r "$src" "$here/kibel/play"
du -sh "$here/kibel/play"
