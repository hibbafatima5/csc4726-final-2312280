#!/bin/bash

if [ $# -eq 0 ]; then
echo "Usage: sudo ./backup.sh team"
exit 1
fi
team="$1"

if [ -d "/srv/$team" ]; then
file="/srv/backups/${team}_$(date +%F).tar.gz"
else
echo "/srv/$team does not exist"
exit 1
fi

if tar -czf "$file" "/srv/$team"; then
echo "Backup saved to $file"
else
echo "Backup failed"
exit 1
fi
