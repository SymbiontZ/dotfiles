export ZSH="$HOME/shared/.oh-my-zsh"
export PATH="$HOME/.local/bin:$PATH"

plugins=(git sudo zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

if grep -qi "cachyos" /etc/os-release; then
	alias sysinfo="echo CachyOS Gaming Env"
else
	alias sysinfo="echo Arch Dev Env"
fi

alias mise-regenerate="mise install && mise prune --yes"

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
eval "$(mise activate zsh)"
eval "$(starship init zsh)"
fastfetch
