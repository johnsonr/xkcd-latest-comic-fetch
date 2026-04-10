#!/usr/bin/env bash
# Fetch the latest xkcd comic details from the xkcd.com API

set -euo pipefail

RESPONSE=$(curl -s https://xkcd.com/info.0.json)

TITLE=$(echo "$RESPONSE" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d['title'])")
IMG=$(echo "$RESPONSE" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d['img'])")
ALT=$(echo "$RESPONSE" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d['alt'])")
NUM=$(echo "$RESPONSE" | python3 -c "import sys, json; d=json.load(sys.stdin); print(d['num'])")

echo "Comic #$NUM"
echo "Title:     $TITLE"
echo "Image URL: $IMG"
echo "Alt Text:  $ALT"
