#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
url=https://github.com/InukaAsith/TwinDesk/releases/download/v3.3.5/TwinDesk-Setup-3.3.5.exe
if [[ -n "${DONOR:-}" ]]; then cp "$DONOR" "$work/upstream.exe"; else curl -fL "$url" -o "$work/upstream.exe"; fi
echo "7696a70abb99bcbf49e22cc3c303237ff5989de1c9dc1505aeb2fbc12aedf336  $work/upstream.exe"|sha256sum -c -
7z x -o"$work/unpacked" "$work/upstream.exe"
7z x -o"$work/app" "$work/unpacked/\$PLUGINSDIR/app-64.7z"
node prepare.cjs "$work/app"
mkdir -p ../../windows/dist
makensis -V2 -DSTAGE="$work/app" -DPLUGIN="$work/unpacked/\$PLUGINSDIR" setup.nsi
