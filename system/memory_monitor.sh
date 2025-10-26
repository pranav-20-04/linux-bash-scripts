#!/bin/bash
THRESHOLD=80
USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}' | cut -d'.' -f1)
if [ $USAGE -gt $THRESHOLD ]; then
  echo "[ALERT] High memory usage: $USAGE%"
else
  echo "Memory usage OK: $USAGE%"
fi
