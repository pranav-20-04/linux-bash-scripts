#!/bin/bash
FOLDER="$1"
PREFIX="$2"
COUNT=1
for file in "$FOLDER"/*; do
  EXT="${file##*.}"
  mv "$file" "$FOLDER/${PREFIX}${COUNT}.${EXT}"
  ((COUNT++))
done
echo "[INFO] Files renamed with prefix '$PREFIX'."
