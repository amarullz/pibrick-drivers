#!/bin/bash

# Check whether system suspend is supported
if [ -r /sys/power/state ] && grep -qw "mem" /sys/power/state; then
    bash /etc/pibrick/actions/suspend.sh
    exit $?
fi

# Enter/Exit low power
bash /etc/pibrick/actions/lowpower.sh

## Display On/Off
bash /etc/pibrick/actions/display-on-off.sh

## Use wlroot display off:
# bash /etc/pibrick/actions/on-off-display-wlroot.sh

## Enable/Disable Keyboard
bash /etc/pibrick/actions/keyboard-on-off.sh
