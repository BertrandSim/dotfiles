#!/bin/sh
# mirror a 16:10 local screen onto a 16:9 external screen
# using the _internal_ screen's resolution as a reference.
# |=======================|
# |  :               :    |
# |  :               : e  |
# |  :      int      : x  |
# |  :               : t  |
# |  :               :    |
# |=======================|
# use a lower resolution for the external tv with a ~60Hz framerate
# as compared to a higher resolution with only 30Hz framerate
# width of 3200 is computed from 1800*(16/9) instead of 1800*(16/10)
# translation by (3200-2880)/2 = 160
xrandr --output eDP --primary --mode 2880x1800 --scale 1x1 --pos 0x0 --rotate normal \
  --output HDMI-A-0 --mode 2560x1440 --scale-from 3200x1800 --pos -160x0 \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off

# 3840x2160     30.00    25.00    24.00    29.97    23.98  
# 4096x2160     30.00    25.00    24.00    29.97    23.98  
# 2560x1440     59.95  
# 1920x1200     30.00  
# 1920x1080     60.00    50.00    59.94    30.00    25.00    24.00    29.97    23.98 
