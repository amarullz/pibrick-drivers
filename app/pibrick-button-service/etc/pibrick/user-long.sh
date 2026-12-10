#!/bin/bash

# User defined exec

# If it's support suspend, turn off the display without suspend
if [ -r /sys/power/state ] && grep -qw "mem" /sys/power/state; then
    ## Display On/Off
    bash /etc/pibrick/actions/display-on-off.sh

    current_display_status=$(cat `find /sys -name pibrick_display_enable | grep dsi`)
    if [ "$current_display_status" -eq 0 ]; then
        # Blink dim orange when screen off
        pibrick-led 100500 blink 0.2 1.5
    else
        pibrick-led reset
    fi

fi

