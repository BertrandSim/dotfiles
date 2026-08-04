#!/bin/sh
# pans to the leftmost edge
# by moving the mousepointer to the left edge of the display

mouseloc=$(xdotool getmouselocation)
mouseloc_y=$(echo ${mouseloc} | awk '{print $2}' | awk -F':' '{print $2}')
# echo ${mouseloc_y}
# rightmost_x=$(xdotool getdisplaygeometry | awk '{print $1}')

# echo xdotool mousemove 0 ${mouseloc_y}
  # offset slightly
xdotool mousemove 12 ${mouseloc_y}
