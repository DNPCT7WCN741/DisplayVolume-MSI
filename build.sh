#!/bin/sh
set -eu
cd "$(dirname "$0")"
stage=$(mktemp -d "$TMPDIR/DisplayVolume.XXXXXXXX")
app="$stage/显示器音量.app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp -X Info.plist "$app/Contents/"
cp -X Resources/Volume.icns "$app/Contents/Resources/"
cp -X LICENSE "$app/Contents/Resources/"
swiftc -swift-version 5 Sources/Core.swift tests/main.swift -o "$stage/core-tests"
"$stage/core-tests"
swiftc -O -swift-version 5 -target arm64-apple-macos15.0 Sources/*.swift -o "$app/Contents/MacOS/DisplayVolume"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
echo "$app"
