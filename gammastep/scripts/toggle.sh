#!/bin/bash

STATE="$HOME/.cache/gammastep.state"

mkdir -p "$HOME/.cache"

echo "Before:"
cat "$STATE" 2>/dev/null || echo "(missing)"

pkill -USR1 gammastep

if grep -q enabled "$STATE" 2>/dev/null; then
    echo paused > "$STATE"
else
    echo enabled > "$STATE"
fi

echo "After:"
cat "$STATE"
