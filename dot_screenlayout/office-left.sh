#!/bin/sh
# Places external secondary output to the left of primary.
# Secondary output could be HDMI, DisplayPort-0|1, 
#  as specified by the first arg, 
#  or chosen automatically 

con=$(xrandr | awk '/\<connected/ {print $1}')
echo "Connected devices: $con"
output_dev=${1:-$(echo $con | awk '{print $2}')}
echo "Selected device: $output_dev"

# exit if no secondary output found
if [ -z "$output_dev" ]; then
  echo "No secondary output device found. Exiting..."
  exit 1
fi

xrandr --output eDP --primary --mode 2880x1800 --scale 1x1 --pos 1920x600 --rotate normal \
--output $output_dev --mode 1920x1080 --pos 0x0 --scale 1x1 --rate 60 --rotate normal
# --output $output_dev --mode 1920x1080 --pos 0x0 --scale 2x2 --rate 60 --rotate normal
# --output DisplayPort-0 --off \
# --output DisplayPort-1 --off


# 1920x1080     60.00+  100.00    50.00    59.94    # 16:9
# 1680x1050     60.00                               # 16:10
# 1600x900      60.00                               # 16:9
# 1280x1024     75.02    60.02                      # 5:4
# 1440x900      60.00                               # 16:10
# 1280x800      60.00                               # 16:10
# 1152x864      75.00                               # 4:3
# 1280x720      60.00    50.00    59.94  
# 1024x768      75.03    60.00  
# 800x600       75.00    60.32  
# 720x576       50.00  
# 720x480       60.00    59.94  
# 640x480       75.00    60.00    59.94  
# 720x400       70.08  
