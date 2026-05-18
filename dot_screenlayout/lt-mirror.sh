#!/bin/sh
# mirror a 16:10 local screen onto a 4:3 external screen
# using the _external_ screen's resolution as a reference.
# |===============|
# |   local       |
# |---------------|
# |               |
# |    ext        |
# |               |
# |---------------|
# |               |
# |===============|
# use a lower resolution for the external tv with a ~60Hz framerate
# as compared to a higher resolution with only 30Hz framerate
# width of ___ is computed from (ext height)*(4/3) instead of ____*(16/10)
xrandr \
  --output eDP  --primary --mode 2880x1800 --scale 0.714x0.714 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 1920x1080 --scale 1x1 --same-as eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off
  # --fb x \

# paste xrandr specs here
# 1152x864      75.00                               # 4:3
#
# see also 
# https://unix.stackexchange.com/questions/101490/mirror-dual-monitors-with-different-resolutions
