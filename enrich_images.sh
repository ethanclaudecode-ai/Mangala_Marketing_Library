#!/bin/bash
# Image enrichment script for Marketing Library
# Usage: enrich_images.sh <folder_name>
# e.g., enrich_images.sh 06_Reddit

set -e

BASE=~/Desktop/Mangala_Marketing_Library
FOLDER="$1"

if [ -z "$FOLDER" ]; then
  echo "Usage: $0 <folder_name>"
  exit 1
fi

FOLDER_PATH="$BASE/$FOLDER"
echo "=== Processing folder: $FOLDER ==="

# Process each .md file
for mdfile in "$FOLDER_PATH"/*.md; do
  [ -f "$mdfile" ] || continue
  
  basename_noext=$(basename "$mdfile" .md)
  echo "--- Processing: $basename_noext ---"
  
  # Check if already has images
  if grep -q '!\[' "$mdfile" 2>/dev/null; then
    echo "  SKIP: already has images"
    continue
  fi
  
  # Extract source URL
  source_url=$(grep 'Source:' "$mdfile" | head -1 | sed 's/.*Source[: ]*//' | sed 's/\*\*//g' | awk '{print $1}')
  
  if [ -z "$source_url" ]; then
    echo "  SKIP: no source URL found"
    continue
  fi
  
  echo "  Source: $source_url"
  
  # Create media directory
  MEDIA_DIR="$FOLDER_PATH/media"
  mkdir -p "$MEDIA_DIR"
  
  # Fetch the page and extract image URLs
  TMPHTML=$(mktemp)
  HTTP_CODE=$(curl -sL -o "$TMPHTML" -w "%{http_code}" \
    -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36" \
    -H "Accept: text/html,application/xhtml+xml" \
    --max-time 30 \
    "$source_url" 2>/dev/null)
  
  if [ "$HTTP_CODE" != "200" ]; then
    echo "  WARN: HTTP $HTTP_CODE for $source_url"
    rm -f "$TMPHTML"
    continue
  fi
  
  # Extract og:image
  OG_IMG=$(grep -oi 'og:image[^>]*content="[^"]*"' "$TMPHTML" 2>/dev/null | grep -o 'content="[^"]*"' | sed 's/content="//;s/"//' | head -1)
  [ -z "$OG_IMG" ] && OG_IMG=$(grep -oi 'content="[^"]*"[^>]*og:image' "$TMPHTML" 2>/dev/null | grep -o 'content="[^"]*"' | sed 's/content="//;s/"//' | head -1)
  
  # Extract twitter:image
  TW_IMG=$(grep -oi 'twitter:image[^>]*content="[^"]*"' "$TMPHTML" 2>/dev/null | grep -o 'content="[^"]*"' | sed 's/content="//;s/"//' | head -1)
  [ -z "$TW_IMG" ] && TW_IMG=$(grep -oi 'content="[^"]*"[^>]*twitter:image' "$TMPHTML" 2>/dev/null | grep -o 'content="[^"]*"' | sed 's/content="//;s/"//' | head -1)
  
  # Extract content images
  CONTENT_IMGS=$(grep -oi '<img[^>]*src="[^"]*"' "$TMPHTML" 2>/dev/null | grep -o 'src="[^"]*"' | sed 's/src="//;s/"//' | grep -v 'data:image' | grep -v 'pixel' | grep -v 'tracking' | grep -v 'avatar' | grep -v 'icon' | head -5)
  
  rm -f "$TMPHTML"
  
  # Build image list
  TMP_IMGS=$(mktemp)
  
  # Add og:image first
  if [ -n "$OG_IMG" ]; then
    echo "$OG_IMG" >> "$TMP_IMGS"
  fi
  
  # Add twitter:image if different
  if [ -n "$TW_IMG" ] && [ "$TW_IMG" != "$OG_IMG" ]; then
    echo "$TW_IMG" >> "$TMP_IMGS"
  fi
  
  # Add content images (up to 3)
  img_count=0
  while IFS= read -r img; do
    [ -z "$img" ] && continue
    [ $img_count -ge 3 ] && break
    
    # Resolve relative URLs
    if echo "$img" | grep -q '^//'; then
      img="https:$img"
    elif echo "$img" | grep -q '^/'; then
      base_domain=$(echo "$source_url" | sed 's|^\(https\?://[^/]*\).*|\1|')
      img="${base_domain}${img}"
    elif ! echo "$img" | grep -q '^https\?://'; then
      base_url=$(echo "$source_url" | sed 's|/[^/]*$||')
      img="${base_url}/${img}"
    fi
    
    # Skip if already in list
    grep -qF "$img" "$TMP_IMGS" 2>/dev/null && continue
    
    echo "$img" >> "$TMP_IMGS"
    img_count=$((img_count + 1))
  done <<< "$CONTENT_IMGS"
  
  # Download images and build embed list
  img_num=1
  EMBED_FILE=$(mktemp)
  
  while IFS= read -r img_url; do
    [ -z "$img_url" ] && continue
    
    # Determine extension
    ext="png"
    echo "$img_url" | grep -qi '\.jpg\|\.jpeg' && ext="jpg"
    echo "$img_url" | grep -qi '\.gif' && ext="gif"
    echo "$img_url" | grep -qi '\.webp' && ext="webp"
    echo "$img_url" | grep -qi '\.svg' && ext="svg"
    
    img_filename="${basename_noext}_$(printf '%02d' $img_num).${ext}"
    img_path="$MEDIA_DIR/$img_filename"
    
    echo "  Downloading image $img_num: $img_url"
    
    HTTP_CODE=$(curl -sL -o "$img_path" -w "%{http_code}" \
      -H "User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36" \
      -H "Referer: $source_url" \
      --max-time 20 \
      "$img_url" 2>/dev/null)
    
    if [ "$HTTP_CODE" = "200" ] && [ -s "$img_path" ]; then
      fsize=$(stat -f%z "$img_path" 2>/dev/null || echo 0)
      if [ "$fsize" -gt 5000 ] && [ "$fsize" -lt 5000000 ]; then
        echo "![${basename_noext} image ${img_num}](./media/${img_filename})" >> "$EMBED_FILE"
        echo "" >> "$EMBED_FILE"
        echo "  OK: saved $img_filename ($fsize bytes)"
      else
        echo "  SKIP: size $fsize bytes (too small or too large)"
        rm -f "$img_path"
      fi
    else
      echo "  FAIL: HTTP $HTTP_CODE"
      rm -f "$img_path"
    fi
    
    img_num=$((img_num + 1))
  done < "$TMP_IMGS"
  
  rm -f "$TMP_IMGS"
  
  # Embed images in the markdown file
  if [ -s "$EMBED_FILE" ]; then
    # Insert after the first --- (separator after Source line)
    # Use a temp file approach with awk
    TMP_MD=$(mktemp)
    inserted=0
    while IFS= read -r line; do
      echo "$line" >> "$TMP_MD"
      if [ "$line" = "---" ] && [ $inserted -eq 0 ]; then
        inserted=1
        echo "" >> "$TMP_MD"
        cat "$EMBED_FILE" >> "$TMP_MD"
      fi
    done < "$mdfile"
    
    if [ $inserted -eq 1 ]; then
      mv "$TMP_MD" "$mdfile"
      img_count_embed=$(wc -l < "$EMBED_FILE" | tr -d ' ')
      echo "  EMBEDDED: images into $basename_noext.md"
    else
      rm -f "$TMP_MD"
      echo "  WARN: couldn't find insertion point"
    fi
  else
    echo "  NO IMAGES FOUND for $basename_noext"
  fi
  
  rm -f "$EMBED_FILE"
  
done

echo "=== Done with folder: $FOLDER ==="
