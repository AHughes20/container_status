#!/bin/bash

# polls web server state and logs to file every minute. run with cron
# runs with elevated privileges 

if [ "$EUID" -ne 0 ]; then
    echo "Run with root privileges (sudo/su)" >&2
    exit 1
fi
podman ps -a --format "{{.Names}} {{.State}} \
{{.Status}}" | while read -r name state status; do
    printf "DATE:%s | NAME:%s | STATE:%s | SINCE:%s\n" \
"$(date '+%Y-%m-%d %H:%M:%S')" "$name" "$state" "$status" \
>> /var/log/lab/lab_containers.log
done
