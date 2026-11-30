# GJ's MacOS .zshrc
# repo: github.com/gjtiquia/.macos_dotfiles

# =======================================
# ubuntu defaults minimalist version
# - replicating default prompt colors

autoload -U colors && colors

# appears before each command

# default: user[n]ame@hostname:currentDir % (where % is zsh default, # if privileged)
# PROMPT='%F{green}%n@%m%f:%F{blue}%~%f %# '

# minimal with time in bash style: [time] currentDir $
# PROMPT='%F{green}[%D{%H:%M:%S}]%f %F{blue}%~%f %(!.#.$) '
PROMPT='%F{green}%D{%H:%M:%S}%f %F{blue}%~%f %(!.#.$) '

# =======================================
# oh-my-zsh minimalist version

# Initialize the completion system
autoload -Uz compinit
compinit

# Enable colors for the 'ls' command 
export CLICOLOR=1

# 'G' enables color, 'F' adds symbols (like / for dirs)
# alias ls='ls -GF'

# https://github.com/eza-community/eza
# 'F' adds symbols (like / for dirs)
# 'G' display as grid
# piping like 'ls -la | rg -i search_term' still works!
# tree: --tree --level=2
# git status: --git
alias ls='eza --icons -F -G'

# Tell the Zsh completion system to use the same colors as 'ls'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# For the completion list to be "selectable" 
# (so you can see the colors clearly while navigating)
zstyle ':completion:*' menu select

# Load the native Zsh line editor widget (for editing command in neovim)
autoload -Uz edit-command-line
zle -N edit-command-line

# =======================================
# BASE SETUP
# - keybindings and aliases

export EDITOR=nvim
export MANPAGER='nvim +Man!'

# vi keybindings
bindkey -v

# edit-command-line for vi keybindings
# Press Esc to enter normal mode, then press v
bindkey -M vicmd 'v' edit-command-line

# alias - shortcuts
alias v="nvim"
alias lg="lazygit"
alias ff="fastfetch"
alias c="clear"
alias q="exit"
alias tn="tmux-new"
alias tmux-new="~/.tmux/tmux-new.sh"
alias cpwd="pwd | pbcopy"

# alias - dotfiles
alias nvimrc="cd ~/.config/nvim"

# dotfiles management
DOTFILES_HOME=$HOME
DOTFILES_GIT_DIR=.macos_dotfiles
alias dotfiles="git --git-dir=$DOTFILES_HOME/$DOTFILES_GIT_DIR/ --work-tree=$DOTFILES_HOME"

# =======================================
# ENV SETUP
# - most of these have to do with adding to PATH

# setup local binaries
export PATH="$PATH:$HOME/.local/bin"

# android studio platform tools (eg. adb) and build tools (eg. aapt)
export PATH="$PATH:$HOME/Library/Android/sdk/platform-tools"
export PATH="$PATH:$HOME/Library/Android/sdk/build-tools/36.1.0"


# homebrew setup
eval "$(/opt/homebrew/bin/brew shellenv)"

# nvm setup
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# bob setup
export PATH="$PATH:$HOME/.local/share/bob/nvim-bin"

# direnv setup
eval "$(direnv hook zsh)"

# bun completions
[ -s "/Users/gjtiquia/.bun/_bun" ] && source "/Users/gjtiquia/.bun/_bun"

# bun setup
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# opencode setup
export PATH="$HOME/.opencode/bin:$PATH"

# go setup
export PATH="$HOME/go/bin:$PATH"

# .NET Core SDK tools setup
export PATH="$PATH:/Users/gjtiquia/.dotnet/tools"

# =======================================
# TOOLS SETUP
# - needs to be set after ENV SETUP cuz some tools are installed via `go install`

# fzf setup
source <(fzf --zsh)

# yazi setup
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

# zoxide setup
eval "$(zoxide init zsh)"

# ifg setup
eval "$(ifg --sh)"

# =======================================

# Unity CLI
. "/Users/gjtiquia/.unity/env"
