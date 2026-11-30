export EDITOR="nvim"
export VISUAL="nvim"

# Launch Hyprland after tty1 login. Opt in per machine with:
#   touch ~/.config/autostart-hyprland
if [[ -f ~/.config/autostart-hyprland && -z $WAYLAND_DISPLAY && $(tty) == /dev/tty1 ]]; then
	exec start-hyprland
fi
