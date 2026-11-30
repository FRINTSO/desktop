export EDITOR="nvim"
export PATH="$HOME/desktop/bin:$HOME/.local/bin:$PATH"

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

# Plugins
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh

bindkey -s ^f "tmux-sessionizer\n"

alias clipboard="wl-copy"

# Node
export PATH="$HOME/.npm-global/bin:$PATH"
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Turso
export PATH="$PATH:/home/wlm/.turso"
