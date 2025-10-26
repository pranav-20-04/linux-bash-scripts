#!/bin/bash
echo "[INFO] Adjusting system parameters..."
sudo sysctl vm.swappiness=10
sudo sh -c 'echo 3 > /proc/sys/vm/drop_caches'
echo "[INFO] Performance tuning applied!"
