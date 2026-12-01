#!/usr/bin/env bash
# Builds ComplianceDesk-Windows.zip: these Windows files plus the application source in app\.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../.." && pwd)"
out="${1:-$root/ComplianceDesk-Windows.zip}"
stage="$(mktemp -d)/ComplianceDesk"
mkdir -p "$stage/app"
git -C "$root" archive HEAD | tar -x -C "$stage/app"
rm -rf "$stage/app/deploy/windows" "$stage/app/.github" "$stage/app/CNAME"
cp "$here"/*.bat "$here"/*.ps1 "$here"/docker-compose.yml "$here/READ ME FIRST.txt" "$stage/"
(cd "$(dirname "$stage")" && rm -f "$out" && zip -qr "$out" ComplianceDesk)
echo "$out"
