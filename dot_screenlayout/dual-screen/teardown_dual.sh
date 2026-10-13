#!/bin/sh

# resets display settings to show on primary output only,
# with preferred resolution on primary output

xrandr --output eDP --panning 0x0

xrandr --output eDP --primary --preferred --scale 1x1 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --off \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off
