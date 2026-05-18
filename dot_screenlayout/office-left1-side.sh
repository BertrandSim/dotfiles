#!/bin/sh
# places external hdmi output via adapter on the left of primary
xrandr --output eDP --primary --mode 2880x1800 --scale 1x1 --pos 1920x600 --rotate normal \
--output DisplayPort-1 --mode 1680x1050 --scale 1x1 --pos 0x0 --rotate right \
--output HDMI-A-0 --off \
--output DisplayPort-0 --off

# --output DisplayPort-1 --mode 1920x1080 --scale 1x1 --pos 0x0 --rate 100 --rotate right \

  #  1920x1080     60.00 + 100.00*   50.00    59.94  
  #  1680x1050     60.00  
  #  1600x900      60.00  
  #  1280x1024     75.02    60.02  
