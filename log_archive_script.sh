#!/bin/bash

THEPATH=/var/log
NAME=${SUDO_USER:-$USER}
USER_ID=$(id -u)
CURRENT_PATH=/home/$NAME/Log_Archive_Tool
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
DIR="$CURRENT_PATH/log_archives"
ARCHIVE_NAME="logs_archive_$TIMESTAMP.tar.gz"

#* Check for root privileges
if [ "$USER_ID" -ne 0 ]; then
    echo "unable to apply command, must have permissions"
    exit 1
fi

#* Check if archive folder exists, create if not
if [ ! -d "$DIR" ]; then
    mkdir -p "$DIR"
    echo "Folder Created: $DIR"
else
    echo "Folder exists"
fi

#* Create the compressed archive
tar -cvzf "$DIR/$ARCHIVE_NAME" $THEPATH

#* Log this archive event (append, not overwrite)
if [ ! -f "$DIR/archive.log" ]; then
    touch "$DIR/archive.log"
    echo "Created new archive.log"
fi

echo "Archive Filename: $ARCHIVE_NAME | Date: $(date +%m/%d/%Y) | Time: $(date +%H:%M:%S)" >> "$DIR/archive.log"