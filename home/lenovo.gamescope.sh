#!/bin/bash
# Gamescope launcher for games - handles resolution and prevents flickering
# Usage: gamescope.sh [game command] [game args]

# Set up Gamescope with proper resolution and refresh rate
export GDK_SCALE=2
export GDK_DPI_SCALE=0.5
export SDL_VIDEO_BUFFERS=2
export SDL_VIDEO_FULLSCREEN_DESKTOP=0

# Create Gamescope instance
exec gamescope \
  --width 3440 \
  --height 1440 \
  --refresh-rate 180 \
  --backend=nvidia \
  --display=wayland \
  --mute \
  -- \
  "$@"