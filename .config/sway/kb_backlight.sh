#!/bin/bash

STATE_FILE="/tmp/kb_brightness_level"
DEVICE="kbd_backlight"
STEP="5%"

# Function to save current state
save_state() {
    brightnessctl --device=$DEVICE get > "$STATE_FILE"
}

case $1 in
    up)
        brightnessctl --device=$DEVICE set +"$STEP"
        save_state
        ;;
    down)
        brightnessctl --device=$DEVICE set "$STEP"-
        save_state
        ;;
    off)
        save_state
        brightnessctl --device=$DEVICE set 0
        ;;
    on)
        if [ -s "$STATE_FILE" ]; then
            SAVED_VAL=$(cat "$STATE_FILE")
            # If saved value is 0 (it was off when saved), default to 20%
            [ "$SAVED_VAL" -eq 0 ] && SAVED_VAL="20%"
            brightnessctl --device=$DEVICE set "$SAVED_VAL"
        else
            brightnessctl --device=$DEVICE set 50%
        fi
        ;;
esac
