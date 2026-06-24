#!/bin/bash

if pgrep -x "wayvnc" > /dev/null; then
    # Server is running
    echo '{"text": "ON", "class": "on", "tooltip": "Server is running"}'
else
    # Server is off
    echo '{"text": "OFF", "class": "off", "tooltip": "Server is disconnected"}'
fi
