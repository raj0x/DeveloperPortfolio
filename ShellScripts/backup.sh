#!/usr/bin/env bash
# Author: Raj Gupta
# Purpose: Create a timestamped compressed backup of a supplied folder.

set -o pipefail

usage() {
    echo "Usage: ./backup.sh <folder>"
}

if [[ $# -lt 1 || -z "${1:-}" ]]; then
    usage
    exit 1
fi

SOURCE_FOLDER="$1"
if [[ ! -d "$SOURCE_FOLDER" ]]; then
    echo "Error: folder does not exist: $SOURCE_FOLDER" >&2
    exit 1
fi

SOURCE_ABS="$(cd "$SOURCE_FOLDER" 2>/dev/null && pwd -P)" || {
    echo "Error: could not access folder: $SOURCE_FOLDER" >&2
    exit 1
}

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR" || {
    echo "Error: could not create backup directory: $BACKUP_DIR" >&2
    exit 1
}

TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
BACKUP_NAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE_ABS")" "$(basename "$SOURCE_ABS")"; then
    BACKUP_SIZE="$(du -h "$BACKUP_PATH" | awk '{print $1}')"
    printf 'Backup created successfully: %s\n' "$BACKUP_NAME"
    printf 'Backup size: %s\n' "$BACKUP_SIZE"
    printf '[%s] SUCCESS - %s (%s) from %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$BACKUP_NAME" "$BACKUP_SIZE" "$SOURCE_ABS" >> "$LOG_FILE"
else
    echo "Error: backup creation failed." >&2
    printf '[%s] FAILED - backup of %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$SOURCE_ABS" >> "$LOG_FILE"
    rm -f "$BACKUP_PATH"
    exit 1
fi
