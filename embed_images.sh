#!/bin/bash
# Simple image embedder - inserts image references after the --- separator
# Usage: embed_images.sh <md_file>

MD_FILE="$1"
if [ -z "$MD_FILE" ] || [ ! -f "$MD_FILE" ]; then
  echo "Usage: $0 <md_file>"
  exit 1
fi

FOLDER=$(dirname "$MD_FILE")
BASENAME=$(basename "$MD_FILE" .md)
MEDIA_DIR="$FOLDER/media"

# Check if already has images
if grep -q '!\[' "$MD_FILE" 2>/dev/null; then
  echo "SKIP: already has images"
  exit 0
fi

# Find images in media directory matching this file
IMGS=$(ls "$MEDIA_DIR"/${BASENAME}_*.* 2>/dev/null | sort)
if [ -z "$IMGS" ]; then
  echo "SKIP: no images found in media/"
  exit 0
fi

# Build embed block
EMBED=""
for img in $IMGS; do
  img_rel="./media/$(basename "$img")"
  EMBED="${EMBED}![${BASENAME}](${img_rel})

"
done

# Insert after first --- line
TMP=$(mktemp)
inserted=0
while IFS= read -r line || [ -n "$line" ]; do
  echo "$line" >> "$TMP"
  trimmed=$(echo "$line" | sed 's/^[[:space:]]*//' | sed 's/[[:space:]]*$//')
  if [ "$trimmed" = "---" ] && [ $inserted -eq 0 ]; then
    inserted=1
    echo "" >> "$TMP"
    echo "$EMBED" >> "$TMP"
  fi
done < "$MD_FILE"

if [ $inserted -eq 1 ]; then
  mv "$TMP" "$MD_FILE"
  echo "OK: embedded $(echo "$IMGS" | wc -l | tr -d ' ') images"
else
  rm -f "$TMP"
  echo "WARN: no --- separator found"
fi
