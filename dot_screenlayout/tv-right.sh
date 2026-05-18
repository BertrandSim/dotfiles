#!/bin/sh
# use a lower resolution for the tv with a ~60Hz framerate
# as compared to a higher resolution with only 30Hz framerate
xrandr --output eDP --primary --mode 2880x1800 --scale 1x1 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 2560x1440 --scale 1x1 --right-of eDP --rotate normal \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

# 3840x2160     30.00    25.00    24.00    29.97    23.98  
# 4096x2160     30.00    25.00    24.00    29.97    23.98  
# 2560x1440     59.95  
# 1920x1200     30.00  
# 1920x1080     60.00    50.00    59.94    30.00    25.00    24.00    29.97    23.98 
