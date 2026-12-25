#!/usr/bin/env bash

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -n $TERMUX_VERSION || $PREFIX == *com.termux* ]]; then
	PLATFORM=termux
elif [[ -f /etc/arch-release ]]; then
	PLATFORM=arch
else
	PLATFORM=unknown
fi

as_root() {
	if [[ $PLATFORM == termux ]]; then
		"$@"
	else
		sudo "$@"
	fi
}

pkgs() {
	case $PLATFORM in
	arch) sudo pacman -S --needed --noconfirm "$@" ;;
	termux) pkg install -y "$@" ;;
	*)
		echo "ERROR: no package manager for platform: $PLATFORM" >&2
		return 1
		;;
	esac
}

# Exit the calling setup script unless running on one of the given platforms.
only_on() {
	local platform
	for platform in "$@"; do
		[[ $platform == "$PLATFORM" ]] && return
	done
	echo "SKIP: $(basename "$0") only runs on: $*"
	exit 0
}

clone() {
	local url="$1"
	local dst="$2"

	[[ -d "$dst" ]] || git clone --depth=1 "$url" "$dst"
}

link() {
	local src="$DOTFILES/$1"
	local dst="$2"

	if [[ ! -e "$src" ]]; then
		echo "ERROR: source does not exist: $src" >&2
		return 1
	fi

	mkdir -p "$(dirname "$dst")"

	if [[ -L "$dst" ]]; then
		# Already a symlink, overwrite is safe
		ln -sfn "$src" "$dst"
	elif [[ -e "$dst" ]]; then
		# Real file or dir, back it up
		echo "BACKUP: $dst -> $dst.bak"
		mv "$dst" "$dst.bak"
		ln -sfn "$src" "$dst"
	else
		ln -sfn "$src" "$dst"
	fi

	echo "  $dst -> $src"
}
