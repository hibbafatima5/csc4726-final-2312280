#!/bin/bash

if [ $# -eq 0 ]; then
echo "Usage: sudo ./setup.sh N"
exit 1
fi
N="$1"

for group in sales$N hr$N; do
if getent group $group > /dev/null; then
echo "group $group already exists"
else
groupadd $group
echo "created group $group"
fi
done

for user in ali$N sara$N omar$N zara$N; do
if id $user >/dev/null 2>&1; then
echo "user $user already exists"
else
useradd -m $user
echo "created user $user"
fi 
done

usermod -aG sales$N ali$N
usermod -aG sales$N sara$N
usermod -aG hr$N omar$N
usermod -aG hr$N zara$N

for team in sales$N hr$N; do
mkdir -p /srv/$team
chown root:$team /srv/$team
chmod 2770 /srv/$team
done

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "setup finished for N=$N"
