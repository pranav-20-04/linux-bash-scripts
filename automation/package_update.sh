#!/bin/bash
echo "[INFO] Updating system packages..."
if command -v apt &> /dev/null; then
  sudo apt update && sudo apt upgrade -y
elif command -v pacman &> /dev/null; then
  sudo pacman -Syu --noconfirm
fi
echo "[INFO] Packages updated."
