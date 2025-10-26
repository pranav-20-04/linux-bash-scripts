#!/bin/bash
if command -v ufw &> /dev/null; then
  sudo ufw status verbose
elif command -v firewall-cmd &> /dev/null; then
  sudo firewall-cmd --list-all
else
  echo "No firewall detected"
fi
