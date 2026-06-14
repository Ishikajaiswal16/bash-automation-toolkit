#!/bin/bash

LOG_FILE="../logs/health.log"

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

timestamp=$(date '+%Y-%m-%d %H:%M:%S')

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print int(100-$8)}')
memory_usage=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 *100}')
disk_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "[$timestamp] CPU=${cpu_usage}% MEM=${memory_usage}% DISK=${disk_usage}%"

if [ "$cpu_usage" -gt "$CPU_THRESHOLD" ]; then
    echo "[$timestamp] ALERT: CPU usage is ${cpu_usage}%" >> "$LOG_FILE"
fi

if [ "$memory_usage" -gt "$MEM_THRESHOLD" ]; then
    echo "[$timestamp] ALERT: Memory usage is ${memory_usage}%" >> "$LOG_FILE"
fi

if [ "$disk_usage" -gt "$DISK_THRESHOLD" ]; then
    echo "[$timestamp] ALERT: Disk usage is ${disk_usage}%" >> "$LOG_FILE"
fi
