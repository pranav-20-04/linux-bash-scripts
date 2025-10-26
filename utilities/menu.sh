#!/bin/bash
echo "1) System Info"
echo "2) Disk Usage"
echo "3) CPU Usage"
echo "Choose option:"
read OPT
case $OPT in
  1) ./system/system_info.sh ;;
  2) ./system/disk_usage_alert.sh ;;
  3) ./system/cpu_monitor.sh ;;
  *) echo "Invalid option" ;;
esac
