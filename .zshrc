export ZSH="$HOME/.oh-my-zsh"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANPAGER="less -R --use-color -Dd+r -Du+b"

plugins=(
	git
	zsh-syntax-highlighting
	zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh
export FZF_DEFAULT_OPTS='--color=fg:7,bg:0,fg+:7,bg+:8,hl:3,pointer:7,marker:8'

PATH="$PATH:$HOME/.local/bin"

eval "$(zoxide init --cmd cd zsh)"
eval "$(starship init zsh)"

# pnpm
export PNPM_HOME="/home/ryfenri/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

setopt EXTENDED_GLOB
unsetopt hist_verify

function onep() {
	local message="$1"

	git add -A && \
	git commit -m "$message" && \
	git push || echo -e "\nFailed to push changes"
}

function push_obsidian() {
	local current_date=$(date '+%d/%m/%Y %I:%M:%S')

	cd ~/personal || return 1

	git add . && \
	git commit -m "vault: $current_date" && \
	git push 

	cd -
}

function pull_obsidian() {
	cd ~/personal || return 1
	git pull
	cd -
}

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

function install_pkgs() {
	local ret
	local pkg
	local packages="$HOME/dotfiles/packages"

	sudo pacman -S "$@"
	ret="$?"

	case "$ret" in
		0)
			;;
		2|130)
			return "$ret"
			;;
		*)
			echo "\033[1;33m==>\033[0m Found in the AUR"
			yay -S "$@"
			ret="$?"
			;;
	esac

	if [[ "$ret" -eq 0 ]]; then
		for pkg in "$@"; do
			[[ "$pkg" == --* ]] && continue
			grep -qxF -- "$pkg" "$packages" 2>/dev/null \
				|| echo "$pkg" >> "$packages"
		done
	fi

	return "$ret"
}

function uninstall_pkgs() {
	local packages="$HOME/dotfiles/packages"

	sudo pacman -Rns "$@"

	for pkg in "$@"; do
		sed -i "/^${pkg}[[:space:]]*$/d" "$packages"
	done
}

# global
alias -g C='| wl-copy'

# system
alias l='eza -lh  --icons=auto' # long list
alias lg='eza -lh  --icons=auto --grid' # long list grid
alias ls='eza -1   --icons=auto' # short list
alias ll='eza -lha --icons=auto --sort=name --group-directories-first' # long list all
alias lga='eza -lha --icons=auto --sort=name --group-directories-first --grid' # long list all grid
alias ld='eza -lhD --icons=auto' # long list dirs
alias cp='cp -v'
alias mv='mv -v'

# kitty
alias icat="kitten icat"

# apps
alias v='nvim'
alias cat='bat'
alias noctalia-shell='qs -c noctalia-shell'

alias obps=push_obsidian
alias obpl=pull_obsidian

alias s="yay -Ss"
alias i=install_pkgs
alias u=uninstall_pkgs

fastfetch
