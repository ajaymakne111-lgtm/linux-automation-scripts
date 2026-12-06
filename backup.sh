#!/bin/bash

SOURCE=/var/log

DEST=/backup

TODAY=$(date +%F)

mkdir -p $DEST

tar -czf $DEST/logs-$TODAY.tar.gz $SOURCE

echo "Backup Completed"
