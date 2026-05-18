#!/bin/bash
# mirror a 16:10 local screen onto a 1920x1080 16:9 external screen
# using the _external_ screen's resolution as a reference.
# result is a slightly horizontally squished local screen res.

# based on lt-21-mirror.sh

# get output device: HDMI-A-0 | DisplayPort-1 | DisplayPort-0
# check what 16:9's are available
# scale accordingly

# print list of output devices
echo "Connected devices:"
con=($(xrandr | awk '/\<connected/ {print $1}'))
echo ${con[@]}

echo "Disconnected devices:"
discon=($(xrandr | awk '/\<disconnected/ {print $1}'))
echo ${discon[@]}

# get all avail resos per output
# from https://askubuntu.com/a/1036815/1656149
# TODO generalize to external output?
# $MONITOR = "HDMI-A-0"
MONITOR="eDP"
resos=($(xrandr |
  awk -v monitor="^$MONITOR connected" '/connected/ {p = 0}
    $0 ~ monitor {p = 1}
    /^\s+[0-9]+/ {print $1}'))
widths=($(printf '%s\n' "${resos[@]}" | awk -F'x' '{print $1}'))
heights=($(printf '%s\n' "${resos[@]}" | awk -F'x' '{print $2}'))
# widths=$(echo resos | awk -F'x' '{print $1}')
# heights=$(echo resos | awk -F'x' '{print $2}')
#
# echo ${resos[@]}
# echo ${widths[@]}
# echo ${heights[@]}

# get ratios via np.gcd
# python3 -c 'import numpy; print(numpy.gcd($widths, $heights))'
ratios=($(python3 -c "
import sys, numpy as np

n = len(sys.argv[1:]) // 2
w = np.array(sys.argv[1:1+n], dtype=int)
h = np.array(sys.argv[1+n:], dtype=int)

gcd = np.gcd(w, h) 
w_low = w//gcd
h_low = h//gcd
print(*[f\"{x}:{y}\" for x, y in zip(w_low, h_low)])
" "${widths[@]}" "${heights[@]}"))
#
# echo ${ratios[@]}


# printout
echo ${#resos[@]} "resolutions" for ${monitor}:
paste <(printf "%s\n" "${resos[@]}") <(printf "%s\n" "${ratios[@]}") | column -t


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
