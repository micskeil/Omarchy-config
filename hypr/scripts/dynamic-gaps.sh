#!/bin/bash

# Dynamic gaps script for Hyprland - EVENT-DRIVEN VERSION
# Adds large outer gaps when there's only one window, removes them for multiple windows

# Configuration (format: top,right,bottom,left)
GAPS_SINGLE_TOP=100     # Top gap when there's 1 window
GAPS_SINGLE_SIDES=400   # Left/right gaps when there's 1 window
GAPS_SINGLE_BOTTOM=100  # Bottom gap when there's 1 window

GAPS_MULTI=5            # All gaps when there are 2+ windows

# Track previous state to avoid unnecessary updates
prev_count=-1
prev_workspace=-1

# Function to update gaps based on current state
update_gaps() {
    # Get active workspace ID
    local workspace_id=$(hyprctl activeworkspace -j 2>/dev/null | jq -r '.id')

    if [ -z "$workspace_id" ] || [ "$workspace_id" = "null" ]; then
        return
    fi

    # Count non-floating windows on active workspace
    local window_count=$(hyprctl clients -j 2>/dev/null | jq "[.[] | select(.workspace.id == ${workspace_id} and .floating == false)] | length")

    # Only update if something changed
    if [ "$window_count" != "$prev_count" ] || [ "$workspace_id" != "$prev_workspace" ]; then
        if [ "$window_count" -eq 1 ]; then
            # Single window: use larger side gaps (top,right,bottom,left)
            hyprctl keyword general:gaps_out "${GAPS_SINGLE_TOP},${GAPS_SINGLE_SIDES},${GAPS_SINGLE_BOTTOM},${GAPS_SINGLE_SIDES}" >/dev/null 2>&1
        else
            # Multiple windows: use small uniform gaps
            hyprctl keyword general:gaps_out "${GAPS_MULTI}" >/dev/null 2>&1
        fi

        prev_count=$window_count
        prev_workspace=$workspace_id
    fi
}

# Set initial gaps
update_gaps

# Listen to Hyprland events (requires socat)
if command -v socat >/dev/null 2>&1; then
    # Event-driven mode (efficient)
    socat -U - UNIX-CONNECT:"$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock" | while read -r line; do
        case "$line" in
            openwindow*|closewindow*|movewindow*|workspace*|focusedmon*)
                update_gaps
                ;;
        esac
    done
else
    # Fallback to polling mode if socat is not installed
    echo "Warning: socat not found, using polling mode. Install socat for better performance: sudo pacman -S socat" >&2
    while true; do
        update_gaps
        sleep 1
    done
fi
