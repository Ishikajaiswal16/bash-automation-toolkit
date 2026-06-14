#!/bin/bash

../scripts/backup.sh ../sample_logs

count=$(find ../backups -name "*.tar.gz" | wc -l)

if [ "$count" -gt 0 ]
then
    echo "PASS"
else
    echo "FAIL"
fi
