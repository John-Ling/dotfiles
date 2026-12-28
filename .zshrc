export PATH=$HOME/.local/bin:/usr/local/bin:$PATH
export ZSH="$HOME/.oh-my-zsh"

zstyle ':omz:update' mode auto # disable automatic updates

zstyle ':omz:update' frequency 13

# zstyle ':omz:plugins:nvm' lazy yes
# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# plugins NOTE: zsh-syntax-highlighting must be last
plugins=(git zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# User configuration
#

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi
export SUDO_EDITOR=nvim
export VISUAL=nvim
export EDITOR=nvim

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

alias vim="nvim"
alias open="xdg-open"
alias obsidian-open="xdg-open 'obsidian://open?path=$(pwd)'"
alias tmp="nvim /tmp/$(date +%F).md"
alias wilt="nvim ~/Obsidian/notes/WILT/$(date +%F).md"
alias gcc="gcc -Wall -Wextra -Wpedantic"
alias remove-orphans="sudo pacman -Qdtq | sudo pacman -Rns -"
alias governor="cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"
alias performance="sudo cpupower frequency-set -g performance"
alias powersave="sudo cpupower frequency-set -g schedutil"
alias blue="hyprctl hyprsunset identity > /dev/null"
alias noblue="hyprctl hyprsunset temperature 2500 > /dev/null"
alias set-colour="sudo liquidctl set logo color fixed FF2200 && sudo liquidctl set ring color off"
alias l="ls"
alias gdb="gdb --tui"
alias yay="yay --answerclean None --answerdiff None"
alias vpn-up="sudo wg-quick up wg0"
alias vpn-down="sudo wg-quick down wg0"
alias tkill="tmux kill-server"
alias talt="tmux -L alt"
alias tstart='for i in {1..5}; do tmux new-session -d -s "$(generate_name)"; done && tmux attach'
alias rm="trash"

#
# history config
#

HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups
setopt extended_glob
#source /usr/share/nvm/init-nvm.sh

#PROMPT=$'%n@%m%f %F{green}$(git_prompt_info)\n%F{blue}%~%f $ '
PROMPT=$'%n@%m%f %F{green}$(git_prompt_info)\n%f%~%f $ '
RPROMPT=''

# bun completions
# [ -s "/home/john/.bun/_bun" ] && source "/home/john/.bun/_bun"
#
#
# typeset -A ZSH_HIGHLIGHT_STYLES
# ZSH_HIGHLIGHT_STYLES[command]='fg=green'
# ZSH_HIGHLIGHT_STYLES[alias]='fg=green'
# ZSH_HIGHLIGHT_STYLES[builtin]='fg=builtin'
# ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=red'
# bun
# export BUN_INSTALL="$HOME/.bun"
# export PATH="$BUN_INSTALL/bin:$PATH"
