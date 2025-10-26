#!/bin/bash
HOSTS=("8.8.8.8" "1.1.1.1" "github.com")
for host in "${HOSTS[@]}"; do
  ping -c 2 $host &> /dev/null
  if [ $? -eq 0 ]; then
    echo "$host reachable"
  else
    echo "$host unreachable"
  fi
done
