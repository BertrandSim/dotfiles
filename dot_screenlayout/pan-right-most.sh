#!/bin/sh
# pans to the rightmost edge
# by moving the mousepointer to the right edge of the display

mouseloc=$(xdotool getmouselocation)
mouseloc_y=$(echo ${mouseloc} | awk '{print $2}' | awk -F':' '{print $2}')
# echo ${mouseloc_y}
rightmost_x=$(xdotool getdisplaygeometry | awk '{print $1}')

# echo xdotool mousemove ${rightmost_x} ${mouseloc_y}
xdotool mousemove ${rightmost_x} ${mouseloc_y}
  # offset slightly
xdotool mousemove_relative -- -12 0 
