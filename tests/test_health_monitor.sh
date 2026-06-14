#!/bin/bash

output=$(../scripts/health_monitor.sh)

if echo "$output" | grep -q "CPU="
then
    echo "PASS"
else
    echo "FAIL"
fi
