#!/bin/sh
# quick config 
# with HDMI-A-0 being 1920x1080 -> scaled to 2880x1620
# and DisplayPort-1 being 1920x1080 -> scaled to 2880x1620.
# the internal display pans both HDMI and DisplayPort.
xrandr \
  --output HDMI-A-0 --mode 1920x1080 --scale 1.5x1.5 --pos 0x0 --rotate normal \
  --output DisplayPort-1 --mode 1920x1080 --scale 1.5x1.5 --pos 2880x0 --rotate normal \
  --output eDP --primary --mode 2880x1800 --pos 0x0 --rotate normal --panning 5760x0+0+0 \
  --output DisplayPort-0 --off \
