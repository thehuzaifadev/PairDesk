#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
arch="${1:-x64}"
case "$arch" in
  x64)
    donor=TwinDesk-Setup-3.3.5.exe
    hash=7696a70abb99bcbf49e22cc3c303237ff5989de1c9dc1505aeb2fbc12aedf336
    archive=app-64.7z
    ;;
  arm64)
    donor=TwinDesk-Setup-3.3.5-arm64.exe
    hash=669067742a15d398b2633cb5493ad23491671821c9c2841c4324272b759b7ac3
    archive=app-arm64.7z
    ;;
  *) echo "Unsupported architecture" >&2; exit 2 ;;
esac
url="https://github.com/InukaAsith/TwinDesk/releases/download/v3.3.5/$donor"
if [[ -n "${DONOR:-}" ]]; then cp "$DONOR" "$work/upstream.exe"; else curl -fL "$url" -o "$work/upstream.exe"; fi
echo "$hash  $work/upstream.exe"|sha256sum -c -
7z x -o"$work/unpacked" "$work/upstream.exe"
7z x -o"$work/app" "$work/unpacked/\$PLUGINSDIR/$archive"
if [[ "$arch" == arm64 ]]; then
  # Preview installer: do not distribute the donor's signed shortcuts or sparse packages.
  find "$work/app" -type f \( -iname '*.cer' -o -iname '*.msix' -o -iname '*.shortcut' -o -iname '*.pfx' -o -iname '*.p12' \) -delete
fi
node prepare.cjs "$work/app"
node -e 'const b=require("fs").readFileSync(process.argv[1]); const machine=b.readUInt16LE(b.readUInt32LE(0x3c)+4); if(machine !== (process.argv[2]==="arm64" ? 0xaa64 : 0x8664)) throw Error("Wrong PE architecture"); console.log("Verified PE architecture",machine.toString(16));' "$work/app/PairDesk.exe" "$arch"
mkdir -p ../../windows/dist
makensis -V2 -DARCH="$arch" -DSTAGE="$work/app" -DPLUGIN="$work/unpacked/\$PLUGINSDIR" setup.nsi
