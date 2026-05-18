#!/bin/sh
# mirror a 16:10 local screen onto a 1920x1080 16:9 external screen
# using the _external_ screen's resolution as a reference.
# result is a slightly horizontally squished local screen res.
xrandr --output eDP --primary --mode 2880x1800 --scale-from 1920x1080 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 1920x1080 --scale 1x1 --same-as eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

# paste xrandr specs here
# 1920x1080     60

# used in LT21, S16-0436, S17-0405 in Aug2025
