#!/usr/bin/env bash
# Stage the PilotFrame Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
# package.sh stages bin/pilotframe-nightly alongside bin/pilotframe for tar/AppImage; remove it from
# the Arch handoff so arch-package.sh can rename bin/pilotframe -> bin/pilotframe-nightly cleanly.
rm -f "$stage/bin/pilotframe-nightly"
mkdir "$stage/bin/.pilotframe-nightly"
mv "$stage/bin/pilotframe" "$stage/bin/.pilotframe-nightly/pilotframe"
awk -v real='"$(dirname "$0")/.pilotframe-nightly/pilotframe"' '{ gsub(/@REAL_BIN@/, real); print }' \
  "$here/nightly-package-launch.sh" >"$stage/bin/pilotframe"
chmod 755 "$stage/bin/pilotframe"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
