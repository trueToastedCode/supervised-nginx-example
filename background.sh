#!/bin/bash

# Source utility functions
source /usr/local/bin/setup-functions.sh

# Trap SIGTERM und SIGINT (docker stop sendet SIGTERM)
trap 'echo "Background script received SIGTERM, exiting..."; exit 0' SIGTERM SIGINT

wait_for_service "127.0.0.1" 80

spoolUpDelays=10
echo "Service alive, background job starting in ${spoolUpDelays}s"
sleep $spoolUpDelays

while true; do
    echo "Background script active!"
    sleep 5
done

