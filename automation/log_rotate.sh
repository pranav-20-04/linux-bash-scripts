#!/bin/bash
LOG_FILE="$1"
BACKUP_DIR="$2"
mkdir -p "$BACKUP_DIR"
cp "$LOG_FILE" "$BACKUP_DIR/$(basename $LOG_FILE)-$(date +%F-%H-%M).bak"
echo "" > "$LOG_FILE"
echo "[INFO] Log rotated: $LOG_FILE"
