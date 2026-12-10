#!/bin/bash

LED_DIR="/sys/class/leds"

RED="$LED_DIR/usr-red/brightness"
GREEN="$LED_DIR/usr-green/brightness"
BLUE="$LED_DIR/usr-blue/brightness"

PID_FILE="/tmp/pibrick-led.pid"

# Initial brightness from DTS
DEFAULT_RED=0
DEFAULT_GREEN=5
DEFAULT_BLUE=2

set_color()
{
    local HEX="$1"

    [[ "$HEX" =~ ^[0-9a-fA-F]{6}$ ]] || return 1

    echo $((16#${HEX:0:2})) > "$RED"
    echo $((16#${HEX:2:2})) > "$GREEN"
    echo $((16#${HEX:4:2})) > "$BLUE"
}

led_off()
{
    echo 0 > "$RED"
    echo 0 > "$GREEN"
    echo 0 > "$BLUE"
}

led_reset()
{
    echo "$DEFAULT_RED" > "$RED"
    echo "$DEFAULT_GREEN" > "$GREEN"
    echo "$DEFAULT_BLUE" > "$BLUE"
}

stop_previous()
{
    if [ -f "$PID_FILE" ]; then
        local PID
        PID=$(cat "$PID_FILE")

        if [[ "$PID" =~ ^[0-9]+$ ]] && kill -0 "$PID" 2>/dev/null; then
            kill "$PID"

            # Wait briefly for previous controller to exit.
            for i in {1..20}; do
                kill -0 "$PID" 2>/dev/null || break
                sleep 0.05
            done

            kill -9 "$PID" 2>/dev/null || true
        fi

        rm -f "$PID_FILE"
    fi
}

# Stop previous LED controller before doing anything.
stop_previous

case "$1" in
    off)
        led_off
        exit $?
        ;;

    reset)
        led_reset
        exit $?
        ;;
esac

COLOR="$1"
MODE="${2:-solid}"
ON_TIME="${3:-0.5}"
OFF_TIME="${4:-0.5}"

# Validate color
if [[ ! "$COLOR" =~ ^[0-9a-fA-F]{6}$ ]]; then
    echo "Usage: $0 RRGGBB [solid|blink] [on-time] [off-time]"
    echo "       $0 off"
    echo "       $0 reset"
    exit 1
fi

# Validate mode
if [[ "$MODE" != "solid" && "$MODE" != "blink" ]]; then
    echo "Invalid mode: $MODE"
    exit 1
fi

# Solid color
if [ "$MODE" = "solid" ]; then
    set_color "$COLOR"
    exit $?
fi

# Validate blink intervals
if ! awk -v n="$ON_TIME" 'BEGIN {exit !(n > 0)}' ||
   ! awk -v n="$OFF_TIME" 'BEGIN {exit !(n > 0)}'; then
    echo "Blink intervals must be positive numbers"
    exit 1
fi

# Start background blinking controller.
(
    echo "$BASHPID" > "$PID_FILE"

    trap 'led_off; rm -f "$PID_FILE"; exit 0' TERM INT EXIT

    while true; do
        set_color "$COLOR"
        sleep "$ON_TIME"

        led_off
        sleep "$OFF_TIME"
    done
) </dev/null >/dev/null 2>&1 &

exit 0
