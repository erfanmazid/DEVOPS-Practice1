#!/bin/bash


BACKUP_FILE="$HOME/backups/home_$(date +%Y-%m-%d-%H-%M-%s).tar.gz"

mkdir -p "$HOME/backups"

tar -czf "$BACKUP_FILE" "$HOME"

find "BACKUP_FILE" -name "home_*.tar.gz" type -f +7 -delete 

#and add script to bash_logout
