################################## config dir location
export XDG_CONFIG_HOME="$HOME/.config"

# Would you like to use another custom folder than $ZSH/custom?
export ZSH_CUSTOM=$XDG_CONFIG_HOME/zsh/custom

# If you come from bash you might have to change your $PATH.
#export PATH=/usr/local/bin:$$HOME/bin:PATH

# Path to your oh-my-zsh installation.
export ZSH="/$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="bco"
# ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
export UPDATE_ZSH_DAYS=1

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files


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


# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git vi-mode aws fzf colored-man-pages docker)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# alias ctags="/usr/local/bin/ctags"
# alias mysql="/usr/bin/mycli"
# eval "$(rbenv init -)"
if [ -d "$HOME/bin" ] ; then
	export PATH="$HOME/bin:$PATH"
fi
if [ -d "$HOME/.local/bin" ] ; then
	export PATH="$PATH:$HOME/.local/bin"
fi


################################## custom scripts and commands
source $HOME/bin/custom_commands.sh

################################## curl config location
export CURL_HOME="$HOME/.config/curl"

# ################################## pyenv
# export PYENV_ROOT="$HOME/.pyenv"
# export PATH="$PYENV_ROOT/bin:$PATH"
# export PATH="$PYENV_ROOT/shims:$PATH"
# eval "$(pyenv init -)"

################################## nim
export NIMBLE_ROOT="$HOME/.nimble"
export PATH="$NIMBLE_ROOT/bin:$PATH"

################################## sqlcmd
export PATH="$PATH:/opt/mssql-tools18/bin"

################################## fuzzy finding
export FZF_DEFAULT_OPTS="--extended"
export FZF_CTRL_T_OPTS="--preview='bat --color=always --style=numbers {}' --bind shift-up:preview-page-up,shift-down:preview-page-down"
# alias pf="fzf --preview='less {}' --bind shift-up:preview-page-up,shift-down:preview-page-down"
if ! command -v fd &> /dev/null
then
    # alias fd="fdfind"
    export FZF_CTRL_T_COMMAND="$(which fdfind) --type f --hidden"
else
    export FZF_CTRL_T_COMMAND="$(which fd) --type f --hidden"
fi
# export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

# Fuzzy find directories in which to open tmux sessions
function run-tmux-sessionizer { tsessionizer; zle redisplay; }
zle -N run-tmux-sessionizer
bindkey '^Z' run-tmux-sessionizer

################################## xorg
if [ -z "${DISPLAY}" ] && [ "${XDG_VTNR}" -eq 1 ]; then
	exec startx
fi

################################## misc

export EDITOR="nvim"
export SAM_CLI_TELEMETRY=0
export DOCKER_BUILDKIT=1

stty -ixon

################################## nvm
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

################################## uv
#
eval "$(uv generate-shell-completion zsh)"

################################## opencode

export PATH="$HOME/.opencode/bin:$PATH"

################################### bun

# bun completions
[ -s "/home/bco/.bun/_bun" ] && source "/home/bco/.bun/_bun"

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

################################### ocaml

# eval $(opam env --switch=default)

################################### claude
alias claude="claude --dangerously-skip-permissions"

################################### pi
alias pi="pi --approve"
export GPG_TTY=$(tty)
