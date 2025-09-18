#!/bin/bash


DATE=$(date +%F)

awk -F: '{print $1, $3}' /etc/passwd > "/home/erfanmazid/Documents/logs/passwd_filds_$DATE.txt"

find "/home/erfanmazid/Documents/logs" -name "passwd_filds_*.txt" -type f -mtime +1 -delete


# crontab for every day at 12:00 AM:
# 0 0 * * * /bin/bash /home/erfanmazid/Documents/tamrin-1/Tamrin-5.sh
