#!/bin/bash
# mirror a 16:10 local screen onto a 1920x1080 16:9 external screen
# using the _external_ screen's resolution as a reference.
# result is a slightly horizontally squished local screen res.

# based on lt-21-mirror.sh

# get output device: HDMI-A-0 | DisplayPort-1 | DisplayPort-0
# check what 16:9's are available
# scale accordingly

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

# get all avail resos per connected output
# $MONITOR = "HDMI-A-0"
for monitor in ${con[@]}
do
    resos=($(get_resolutions monitor))
    ratios=($(compute_aspects resos))

    # print resos with aspect ratios
    echo ${#resos[@]} "resolutions for" ${monitor}:
    paste <(printf "%s\n" "${resos[@]}") <(printf "%s\n" "${ratios[@]}") | column -t
done


# see which are 16:9
## use fs
## compute $1x9, $2x16, are these equal?
## filter those.

# then scale-from 1920x1080

# xrandr --output eDP --primary --mode 2880x1800 --scale-from 1920x1080 --pos 0x0 --rotate normal \
#   --output HDMI-A-0 --mode 1920x1080 --scale 1x1 --same-as eDP --rotate normal \
#   --output DisplayPort-0 --off \
#   --output DisplayPort-1 --off

# used in LT21, S16-0436, S17-0405 in Aug2025
# paste xrandr specs here
# 1920x1080     60
