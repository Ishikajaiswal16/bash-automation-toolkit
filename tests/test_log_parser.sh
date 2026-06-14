#!/bin/bash

output=$(../scripts/log_parser.sh ../sample_logs/app.log)

if echo "$output" | grep -q "ERROR : 2"
then
    echo "PASS"
else
    echo "FAIL"
fi
