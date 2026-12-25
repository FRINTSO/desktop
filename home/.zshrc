export EDITOR="nvim"
command -v termux-open-url &>/dev/null && export BROWSER=termux-open-url
# The repo is wherever ~/.zshrc links to, two levels up from this file
DOTFILES="${${(%):-%x}:A:h:h}"
export PATH="$DOTFILES/bin:$HOME/.local/bin:$PATH"

keys=(~/.ssh/(id_|)ed25519_*(N))
keys=(${keys:#*.pub})
(( ${#keys} )) && eval "$(keychain --eval --quiet ${keys[@]:t})"
source <(fzf --zsh)

# Prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
	source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ -r /usr/share/cachyos-zsh-config/cachyos-config.zsh ]]; then
	source /usr/share/cachyos-zsh-config/cachyos-config.zsh
else
	source ~/.local/share/powerlevel10k/powerlevel10k.zsh-theme
	autoload -Uz compinit && compinit
	HISTFILE=~/.zsh_history HISTSIZE=10000 SAVEHIST=10000
	setopt share_history hist_ignore_dups
	# zsh picks vi mode when $EDITOR contains "vi"; cachyos config resets this
	bindkey -e
	bindkey '^[[H' beginning-of-line '^[[F' end-of-line '^[[3~' delete-char
	bindkey '^[[1;5C' forward-word '^[[1;5D' backward-word
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Plugins: from the system package on Arch, cloned by setup/shell on Termux
for plugin in zsh-syntax-highlighting zsh-autosuggestions zsh-history-substring-search; do
	for dir in /usr/share/zsh/plugins ~/.local/share; do
		if [[ -r $dir/$plugin/$plugin.zsh ]]; then
			source $dir/$plugin/$plugin.zsh
			break
		fi
	done
done

bindkey -s ^f "tmux-sessionizer\n"

alias clipboard="clip"

# Node
export PATH="$HOME/.npm-global/bin:$PATH"
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Turso
export PATH="$PATH:$HOME/.turso"

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# OpenCode Bedrock credentials
[ -f ~/.config/opencode/bedrock.env ] && source ~/.config/opencode/bedrock.env

# beavercode
export PATH=$HOME/.beavercode/bin:$PATH

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/Downloads/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/Downloads/google-cloud-sdk/completion.zsh.inc"; fi

# Tab completion for jt (jt help completion)
[ -f ~/.config/jt/completion.zsh ] && source ~/.config/jt/completion.zsh

# Settings for this machine only, not tracked
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
