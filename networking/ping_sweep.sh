#!/bin/bash
echo "===== Users ====="
cut -d: -f1 /etc/passwd
echo "===== Last Login ====="
lastlog
