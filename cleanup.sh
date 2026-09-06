#!/bin/bash

DOWNLOAD_DIR="/mnt/data/media/downloads/complete/anime"
DAYS_OLD=3

# Find files older than X days and process them in a single loop
while IFS= read -r -d '' file; do
  case "$file" in
    *.mkv|*.mp4|*.avi|*.mp3|*.flac)
      links=$(stat -c %h "$file")
      if [[ "$links" -eq 1 ]]; then
        echo "Deleting orphaned file: $file"
        rm -f -- "$file"
      fi
      ;;
  esac
done < <(find "$DOWNLOAD_DIR" -type f -mtime +$DAYS_OLD -print0)

# Clean up empty directories older than X days
find "$DOWNLOAD_DIR" -type d -empty -mtime +$DAYS_OLD -delete
