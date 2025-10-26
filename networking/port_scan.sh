#!/bin/bash
HOST=$1
for port in {20..1024}; do
  timeout 1 bash -c "echo > /dev/tcp/$HOST/$port" &> /dev/null
  if [ $? -eq 0 ]; then
    echo "Port $port open on $HOST"
  fi
done
