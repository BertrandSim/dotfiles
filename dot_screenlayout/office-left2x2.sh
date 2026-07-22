#!/bin/sh
# Places external secondary output to the left of primary.
# Secondary output could be HDMI, DisplayPort-0|1, 
#  as specified by the first arg, 
#  or chosen automatically 
# scales the resolution of secondary output by 2x2.

con=$(xrandr | awk '/\<connected/ {print $1}')
echo "Connected devices: $con"
output_dev=${1:-$(echo $con | awk '{print $2}')}
echo "Selected device: $output_dev"

# exit if no secondary output found
if [ -z "$output_dev" ]; then
  echo "No secondary output device found. Exiting..."
  exit 1
fi

xrandr --output eDP --primary --mode 2880x1800 --pos 3840x360 --rotate normal \
  --output HDMI-A-0 --off \
  --output DisplayPort-0 --off \
  --output DisplayPort-1 --off \
  --output $output_dev --mode 1920x1080 --pos 0x0 --scale 2x2 --rate 60 --rotate normal
