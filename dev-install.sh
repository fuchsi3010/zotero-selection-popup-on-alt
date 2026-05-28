#!/usr/bin/env bash
# Rebuild xpi and drop it into the Zotero profile's extensions dir.
# Quit Zotero before running, then start it again afterwards.
set -euo pipefail
cd "$(dirname "$0")"
PROFILE_DIR="${ZOTERO_PROFILE:-$HOME/.zotero/zotero/919hevrh.default}"
ID="selection-popup-on-alt@f31.eu"

rm -f selection-popup-on-alt.xpi
zip -q selection-popup-on-alt.xpi manifest.json bootstrap.js
cp selection-popup-on-alt.xpi "$PROFILE_DIR/extensions/$ID.xpi"
# Force Zotero to re-scan extensions on next startup
rm -f "$PROFILE_DIR/addonStartup.json.lz4" "$PROFILE_DIR/extensions.ini"
echo "Installed to $PROFILE_DIR/extensions/$ID.xpi"
echo "Start Zotero to load."
