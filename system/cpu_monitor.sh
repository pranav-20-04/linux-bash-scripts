#!/bin/bash
THRESHOLD=85
USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2 + $4)}')
if [ $USAGE -gt $THRESHOLD ]; then
  echo "[ALERT] High CPU usage: $USAGE%"
else
  echo "CPU usage: $USAGE%"
fi
