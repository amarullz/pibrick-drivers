#!/bin/bash

# Enable power drivers
modprobe pibrick_charger
modprobe pibrick_stc3115
modprobe pibrick_battery

## Enable Keyboard
bash /etc/pibrick/actions/keyboard-on-off.sh 1

## Enable Touchscreen
modprobe hyn_ts
modprobe edt_ft5x06

## Restore PWM RGB LED
pinctrl set 12,13,19 a0
