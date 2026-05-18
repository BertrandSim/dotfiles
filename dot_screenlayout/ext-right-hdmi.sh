#!/bin/sh
# extend secondary output [HDMI-A-0] to the _right of_ primary output
# automatically enabling and selecting the resolution of the secondary output if it is connected.
xrandr --output eDP --primary --mode 2880x1800 --scale 1x1 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --auto --scale 1x1 --right-of eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

