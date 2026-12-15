# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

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

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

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

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
  git
  git-commit
  fzf-tab
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# pkg initializations
source /usr/share/nvm/init-nvm.sh   # Init nvm
eval "$(fzf --zsh)"           # fzf
eval "$(zoxide init zsh)"     # Zoxide

source $ZSH/oh-my-zsh.sh

eval "$(starship init zsh)"   # Starship prompt

# User configuration

bindkey -e                    # emacs mode

# options
setopt append_history
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_dups
setopt hist_expire_dups_first
setopt hist_find_no_dups
setopt hist_reduce_blanks
setopt no_beep
setopt inc_append_history
setopt extended_glob

# Hisotry
HISTFILE=~/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000

# >>> Codex installer >>>
export PATH="/home/asura/.local/bin:$PATH"
# <<< Codex installer <<<

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Navigation
alias personal='cd ~/Projects/Personal'
alias work='cd ~/Projects/Work'

# MailSense
alias msbe='cd ~/Projects/Personal/Mailsense/MailSense-be'
alias msfe='cd ~/Projects/Personal/Mailsense/mailsense-nextjs'

# Advotech
alias abe='cd ~/Projects/Work/Advotech/advotech-be'
alias afe='cd ~/Projects/Work/Advotech/advotech-fe-mono-repo'

# PHMIS
alias phbe='cd ~/Projects/Work/Phmis/phmis-be'
alias phfe='cd ~/Projects/Work/Phmis/phmis-fe'

# Git
alias gt='git log --since="midnight" --author="$(git config user.name)" --oneline'

# Docker Postgres
alias pg12='pgcli -h localhost -p 5433 -U asura'
alias pg16='pgcli -h localhost -p 5432 -U asura'

# Docker Mysql
alias mysql9root='docker exec -it mysql9 mysql -u root -p'
alias mysql9='mysql -h 127.0.0.1 -u dev_user -p'

# Secrets
alias advo-pass='copy-secret advotect-prod-pass'
alias git-pass='copy-secret github-server-token'
alias prod-dev-pass='copy-secret prod-dev-pass'
alias prod-token='copy-secret gitlab-codniv-prod'

# Daily updates
alias dupd='nvim ~/Projects/Work/Phmis/daily-updates.txt'
alias duc='copy < ~/Projects/Work/Phmis/daily-updates.txt'

# Misc
#fzf overrides
export FZF_DEFAULT_OPTS='
  --layout=reverse
  --color=fg:#908caa,hl:#ebbcba
  --color=fg+:#e0def4,bg+:#26233a,hl+:#ebbcba
  --color=border:#403d52,header:#31748f,gutter:#191724
  --color=spinner:#f6c177,info:#9ccfd8
  --color=pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa
'

#
#
alias gen-uuid='cat /proc/sys/kernel/random/uuid'
alias ls='eza --color=always --group-directories-first --icons=always'
alias la='eza --all --color=always --group-directories-first --icons=always'
alias ll='eza --long --all --git --color=always --group-directories-first --icons=always'
alias tree="eza --tree --icons"
alias sn='shutdown now'
alias lg='lazygit'
alias advop='cat ~/.secrets/advotech-prod-pass | wl-copy'
alias labp='cat ~/.secrets/gitlab-codniv-prod | wl-copy'
alias hubp='cat ~/.secrets/github-server-token | wl-copy'

# Fastfetch
if (command -v fastfetch &>/dev/null) && [[ -o interactive ]]; then
    fastfetch
fi
