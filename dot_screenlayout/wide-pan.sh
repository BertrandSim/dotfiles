#!/bin/sh

# use single monitor as a wide pannable canvas

reso="2880x1800"
reso_width=$(echo $reso | awk -F'x' '{print $1}')
reso_height=$(echo $reso | awk -F'x' '{print $2}')

reso_width_wide=$(( reso_width * 2))

xrandr --output eDP --panning ${reso_width_wide}x${reso_height}

echo "to turn off panning, run
  xrandr --output eDP --panning 0x0
"

# xrandr --fb 3840x1080 \
#   --output eDP-1 --mode 1920x1080 \
#   --panning 3840x1080

