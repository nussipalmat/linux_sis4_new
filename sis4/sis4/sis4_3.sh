#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Arguments: <script1_path> <script2_path>"
    exit 1
fi

SCRIPT1=$1
SCRIPT2=$2

CRON1="*/5 * * * * $SCRIPT1"
CRON2="*/10 * * * * $SCRIPT2"


(crontab -l 2>/dev/null | grep -Fv "$SCRIPT1"; echo "$CRON1") | crontab -
(crontab -l 2>/dev/null | grep -Fv "$SCRIPT2"; echo "$CRON2") | crontab -

echo "Cron updated successfully!"
