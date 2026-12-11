#!/bin/bash

## Disable Keyboard
bash /etc/pibrick/actions/keyboard-on-off.sh 0

## Disable Touchscreen
rmmod hyn_ts
rmmod edt_ft5x06

## Turn off Green+Blue, and half brightness for the red LED
pinctrl set 13,19 op dh
pinctrl set 12 ip pd

# Disable power drivers
rmmod pibrick_battery
rmmod pibrick_stc3115
rmmod pibrick_charger
