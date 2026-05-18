#!/bin/sh
# mirror a 16:10 local screen onto a 16:9 external screen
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
# 1600 is computed from 2560/(16/9) instead of 2560/(16/10)
xrandr --output eDP --primary --mode 2880x1800 --scale-from 2560x1600 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 2560x1440 --scale 1x1 --same-as eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

# 3840x2160     30.00    25.00    24.00    29.97    23.98  
# 4096x2160     30.00    25.00    24.00    29.97    23.98  
# 2560x1440     59.95  
# 1920x1200     30.00  
# 1920x1080     60.00    50.00    59.94    30.00    25.00    24.00    29.97    23.98 

# see also 
# https://unix.stackexchange.com/questions/101490/mirror-dual-monitors-with-different-resolutions
