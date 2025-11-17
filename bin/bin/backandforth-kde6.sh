#!/usr/bin/env sh

CURRENT_WS=$(qdbus6 org.kde.KWin /KWin currentDesktop)

# Check if previous workspace is recorded
if [ ! -f /tmp/_PLASMA_SCRATCHPAD_PREV_WS ]; then
    echo "1" > /tmp/_PLASMA_SCRATCHPAD_PREV_WS  # Default to workspace 1
fi

if [ "$CURRENT_WS" = "$1" ]; then
    TARGET_WS=$(cat /tmp/_PLASMA_SCRATCHPAD_PREV_WS)
else
    TARGET_WS="$1"
    echo "$CURRENT_WS" > /tmp/_PLASMA_SCRATCHPAD_PREV_WS
fi

# Switch to the selected workspace
if ! qdbus6 org.kde.KWin /KWin setCurrentDesktop "$TARGET_WS"; then
    echo "Error: Failed to switch to workspace $TARGET_WS"
fi
