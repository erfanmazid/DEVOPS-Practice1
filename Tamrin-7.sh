#!/bin/bash

IP_FILE=""
LOG_DIR=""
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/ping_$(hostname)_$(date +%Y-%m-%d-%H-%M-%s).log"

echo "Ping status on $(date) from $(hostname)" > "$LOG_FILE"
echo "-----------------------------------" >> "$LOG_FILE"

while read -r ip; do
    [ -z "$ip" ] && continue
    if ping -c1 -W1 "$ip" &>/dev/null
    then
        echo "$ip is reachable" >> "$LOG_FILE"
    else
        echo "$ip is NOT reachable" >> "$LOG_FILE"
    fi
done < "$IP_FILE"

