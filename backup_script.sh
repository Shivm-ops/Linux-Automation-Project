#!/bin/bash

# Define the folder to backup (Current folder)
# $(pwd) gets the current directory path automatically
source_dir=$(pwd)

# Define where to save the backup
backup_dir="$HOME/backups"

# Get current date and time for unique filename
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

echo "Starting backup of: $source_dir"

# Create backup folder if it doesn't exist
mkdir -p "$backup_dir"

# Create the compressed archive (Zip file)
# tar -czf means: Create, Zip, File
tar -czf "$backup_dir/backup_$timestamp.tar.gz" .

echo "Backup completed!"
echo "File saved at: $backup_dir/backup_$timestamp.tar.gz"
