#!/bin/bash

# --- CONFIG ---
SCREEN="eDP-1"
# USE YOUR EXACT NUMBERS HERE
HIGH_REFRESH="2560x1600@165.000000"
LOW_REFRESH="2560x1600@60.001999"
# ^^^ Check in terminal, as its usually not always the exact value!
# --------------

# Variable to remember the last state
LAST_PROFILE=""

# Monitor loop (Low CPU usage)
while true; do
    # Get current profile
    CURRENT=$(powerprofilesctl get)

    # ONLY RUN if the profile has changed since the last check
    if [[ "$CURRENT" != "$LAST_PROFILE" ]]; then

        echo "Change detected: $LAST_PROFILE -> $CURRENT"

        if [[ "$CURRENT" == "power-saver" ]]; then
            wlr-randr --output "$SCREEN" --mode "$LOW_REFRESH"
        else
            wlr-randr --output "$SCREEN" --mode "$HIGH_REFRESH"
        fi

        # Update the memory so we don't run again until the next change
        LAST_PROFILE="$CURRENT"
    fi

    # Check again in 2 seconds (uses near-zero CPU)
    sleep 2
done
