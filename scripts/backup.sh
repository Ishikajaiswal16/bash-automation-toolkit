#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory>"
    exit 1
fi

SOURCE_DIR=$1
BACKUP_DIR="../backups"

mkdir -p "$BACKUP_DIR"

timestamp=$(date +"%Y%m%d_%H%M%S")

backup_file="$BACKUP_DIR/backup_$timestamp.tar.gz"

tar -czf "$backup_file" "$SOURCE_DIR"

find "$BACKUP_DIR" -type f -name "*.tar.gz" -mtime +7 -delete

echo "Backup created: $backup_file"
