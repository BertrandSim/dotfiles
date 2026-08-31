#!/bin/sh
# mirror a 16:10 local screen onto a 1280x720 16:9 external screen, scaled to 1920x1080 (1.5x1.5)
# using the _external_ screen's resolution (1920x1080) as a reference.
# results is a slightly horizontally squished local screen res.
xrandr --output eDP --primary --mode 2880x1800 --scale-from 1920x1080 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 1280x720 --scale 1.5x1.5 --same-as eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

# paste xrandr specs here
# 1280x720     60 59.94

# used in LT52 in Jan 2026
# LT51 also has the 1280x720 resolution (highest reso) in Aug 2026
