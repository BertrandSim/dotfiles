#!/bin/bash
#
# mirror one or more output devices to have the same resolution, 
# with a 16:9 aspect ratio
#
# Usage: mirror-169 <target_resolution>
# Examples:
#   mirror-169
#   mirror-169 "2880x1620"

# load helper functions
. utils/get_output_devices
. utils/get_reso_aspects

# print list of output devices
echo "Connected devices:"
con=($(get_con))
echo ${con[@]}

echo "Disconnected devices:"
discon=($(get_discon))
echo ${discon[@]}

resos_sel=()
# get avail resos per connected output
for monitor in ${con[@]}
do
    resos=($(get_resolutions monitor))
    ratios=($(compute_aspects resos))

    # print resos with aspect ratios
    echo ${#resos[@]} "resolutions for" ${monitor}:
    reso_aspects=$(paste <(printf "%s\n" "${resos[@]}") <(printf "%s\n" "${ratios[@]}") | column -t)
    echo "$reso_aspects"

    # filter those which are 16:9, and select first resolution 
    resos_sel+=$(echo "$reso_aspects" | awk '/16:9/ {print $1; exit}')
    echo Chosen resolution: ${resos_sel[-1]}
done

# scale-from 1920x1080 or desired width
# eg. 1920x1080 (1280x720, scale 1.5x1.5)
# eg. 2560x1440 (1280x720, scale 2x2)
# eg. 2880x1620 (1920x1080, scale 1.5x1.5)
target_reso=${1:-"1920x1080"}

for (( i=0; i<${#con[@]}; i++ )); do
  xrandr --output ${con[$i]} --mode ${resos_sel[$i]} --scale-from ${target_reso} --pos 0x0 --rotate normal
done
xrandr --output eDP --primary

# xrandr --output eDP --primary --mode 1920x1080 --scale-from 1920x1080 --pos 0x0 --rotate normal \
#   --output HDMI-A-0 --mode 1920x1080 --scale 1x1 --same-as eDP --rotate normal \
#   --output DisplayPort-0 --off \
#   --output DisplayPort-1 --off


# paste xrandr specs here
# LT21, S16-0436, S17-0405 in Aug2025
# 1920x1080     60
# LT27, LT52, S16-0437 in Jan 2026
# 1280x720      60
