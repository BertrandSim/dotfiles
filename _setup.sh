SCRIPTDIR=$(dirname $(realpath "$0"))
ln -s $SCRIPTDIR/dot_inputrc ~/.inputrc
ln -s $SCRIPTDIR/dot_gitconfig ~/.gitconfig
ln -s $SCRIPTDIR/dot_profile ~/.profile
ln -s $SCRIPTDIR/dot_bashrc ~/.bashrc
ln -s $SCRIPTDIR/dot_bash_aliases ~/.bash_aliases
ln -s $SCRIPTDIR/dot_ctags ~/.ctags
# ln -s $SCRIPTDIR/dot_Rprofile ~/.Rprofile
ln -s $SCRIPTDIR/zathurarc ~/.config/zathura/zathurarc
ln -s $SCRIPTDIR/dot_latexmkrc ~/.latexmkrc
ln -s $SCRIPTDIR/dot_screenlayout ~/.screenlayout
ln -s $SCRIPTDIR/ipython_config.py ~/.ipython/profile_default/ipython_config.py 

ln -s $SCRIPTDIR/keyboard-scripts ~/keyboard-scripts
ln -s $SCRIPTDIR/keyboard-scripts/dot_XCompose ~/.XCompose
sudo ln -s $SCRIPTDIR/keyboard-scripts/symbols/sym /usr/share/X11/xkb/symbols/sym # may require permissions; if so, run separately.
sudo cp $SCRIPTDIR/90-remap-logitech-spotlight.hwdb /etc/udev/hwdb.d/ # remap keys on device

ln -s $SCRIPTDIR/dot_i3 ~/.config/i3/config
ln -s $SCRIPTDIR/dot_i3status ~/.config/i3status/config
ln -s $SCRIPTDIR/betterlockscreenrc ~/.config/betterlockscreen/betterlockscreenrc

# setup ~/.bookmarks
./bm_init.sh
chmod +x $SCRIPTDIR/scripts/bm

# setup ff firefox search alias
chmod +x $SCRIPTDIR/scripts/ff

# setup utils
chmod +x $SCRIPTDIR/scripts/bright
chmod +x $SCRIPTDIR/scripts/clip2tex

# evolution mail client config
## rearrange folders
## alternatively, in the GUI, Menu > Folder > Edit Sort Order...
# ln -s $SCRIPTDIR/evolution/mail/folder-tweaks.ini ~/.config/evolution/mail/folder-tweaks.ini
## custom keyboard shortcuts
ln -s $SCRIPTDIR/evolution-mail-custom-shortcuts/accels ~/.config/evolution/accels

# nemo file explorer config
## custom keyboard shortcuts
ln -s $SCRIPTDIR/nemo/accels ~/.gnome2/accels/nemo
