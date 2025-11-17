#!/bin/sh

if [ "$1" = "brave" ]; then
    # BROWSER=brave
    BROWSER=brave-browser
elif [ "$1" = "chromium" ]; then
    BROWSER=chromium
else
    echo "Usage: $0 [brave|chromium] [additional browser args...]"
    exit 1
fi

shift  # Remove the browser name from args

# Use dynamic path
BROWSER_PATH=$(command -v "${BROWSER}")
if [ -z "$BROWSER_PATH" ]; then
    echo "Error: ${BROWSER}-browser not found in PATH."
    exit 1
fi

FLAGS_FILE="$HOME/.config/${BROWSER}-flags.conf"

# Read flags from file, ignoring comments and empty lines
CUSTOM_FLAGS=$(awk '!/^\s*#/ && NF' "$FLAGS_FILE" | xargs)

# Launch browser with flags and remaining arguments
exec "$BROWSER_PATH" $CUSTOM_FLAGS "$@"
