#!/bin/bash

mkdir -p ../backups
mkdir -p ../logs
log_file="../logs/backup.log"

log_action() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$log_file"
}

if [ $# -ne 1 ]; then
    echo "Usage: $0 <directory>"
    echo "Example: $0 /home/user/Documents"
    exit 1
fi

source_dir=$1

if [ ! -d "$source_dir" ]; then
    echo "Error: Directory '$source_dir' does not exist"
    log_action "FAILED: Backup - Directory '$source_dir' not found"
    exit 1
fi

timestamp=$(date '+%Y%m%d_%H%M%S')
backup_name="backup_${timestamp}.tar.gz"
backup_path="../backups/$backup_name"

echo "Creating backup of '$source_dir'..."
tar -czf "$backup_path" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"

if [ $? -eq 0 ]; then
    echo "✅ Backup created: $backup_path"
    size=$(du -h "$backup_path" | cut -f1)
    echo "Backup size: $size"
    log_action "SUCCESS: Created '$backup_path' from '$source_dir' (Size: $size)"
else
    echo "❌ Backup failed"
    log_action "FAILED: Backup from '$source_dir'"
    exit 1
fi

cd ../backups

backup_count=$(ls -1 backup_*.tar.gz 2>/dev/null | wc -l)

if [ $backup_count -gt 5 ]; then
    echo "Keeping only last 5 backups..."
    ls -t backup_*.tar.gz | tail -n +6 | while read old_backup; do
        rm "$old_backup"
        echo "Removed old backup: $old_backup"
        log_action "CLEANUP: Removed old backup '$old_backup'"
    done
fi

cd - > /dev/null

echo ""
echo "Current backups in ../backups/:"
ls -lh ../backups/backup_*.tar.gz 2>/dev/null || echo "No backups found"

log_action "Backup process completed"
