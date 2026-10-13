#!/bin/sh
# quick config 
# with HDMI-A-0 being 1280x720 -> scaled to 1920x1080
# and DisplayPort-1 being 1280x720 -> scaled to 1920x1080.
# the internal display pans both HDMI (left) and DisplayPort-1 (right).
xrandr \
  --output HDMI-A-0 --mode 1280x720 --scale 1.5x1.5 --pos 0x0 --rotate normal \
  --output DisplayPort-1 --mode 1280x720 --scale 1.5x1.5 --pos 1920x0 --rotate normal \
  --output eDP --primary --mode 1920x1200 --pos 0x0 --rotate normal --panning 3840x0+0+0 \
  --output DisplayPort-0 --off \
