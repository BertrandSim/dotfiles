#!/bin/bash

# reflect behavior from kb-layout.sh 
# to other USB keyboards

usbkbd_count=`xinput -list | grep -c "Dell.*keyboard"`
# echo ${usbkbd_count}
if [[ "$usbkbd_count" -gt 0 ]]
then
    usbkbd_ids=`xinput -list | grep "Dell.*keyboard" | awk -F'=' '{print $2}' | cut -c 1-2`
    # echo ${usbkbd_ids}
    for ID in $usbkbd_ids
    do
	# make CapsLock behave like Ctrl
	setxkbmap -device "${ID}" -option ctrl:nocaps	# Caps Lock as Ctrl
	setxkbmap -device "${ID}" -option caps:none	# Caps Lock is disabled

	# setup 3rd layer and compose key
	setxkbmap -device "${ID}" -option lv3:ralt_switch_multikey # Right Alt is 3rd layer, Shift+Right Alt key is Compose	

	# use custom layout, with symbols on 3rd layer:
	setxkbmap -device "${ID}" -layout sym
	#   /usr/share/X11/xkb/symbols/sym
    done
fi
exit 0
