#!/bin/bash
echo "[INFO] Failed login attempts:"
grep "Failed password" /var/log/auth.log | tail -n 20
