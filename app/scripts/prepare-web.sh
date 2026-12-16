#!/usr/bin/env bash
# Copies the web app (from the Naklity repo checkout) into www/ so it is bundled inside the native app.
set -euo pipefail
SRC="${WEB_SRC:-../../Naklity}"
rm -rf www && mkdir -p www
cp "$SRC/index.html" "$SRC/icon.png" "$SRC/privacy.html" "$SRC/terms.html" "$SRC/delete-account.html" www/
echo "web assets ready: $(ls www | tr '\n' ' ')"
