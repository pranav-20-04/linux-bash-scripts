#!/bin/bash
SOURCE="/home/$USER"
DEST="/backup/backup-$(date +%F-%H-%M).tar.gz"
mkdir -p /backup
tar -czf $DEST $SOURCE
echo "[INFO] Backup completed: $DEST"
