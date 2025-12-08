# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

alias nt='open -a iTerm ""'

alias inbox='cd ~/Dropbox/Inbox'

# redfin specific
alias checkstyle='fin lint --fix && fin bazel-test checkstyle && fin bazel-test google_java_format'
alias format='bazel run //tools/google_java_format -- -r'
alias dev='cd $HOME/code/main'
alias python=/usr/local/bin/python3

# git stuff
alias grm='git rm'
alias gcmm='git checkout main'
alias gcms='git checkout stable-master'
alias gfrms='git fetch origin stable-master && git rebase origin/stable-master'
alias gfrm='git fetch origin master && git rebase origin/master'
alias gfrmm='git fetch origin main && git rebase origin/main'
alias ggo='fin gitgo'
alias grrs='git reset --soft'
alias grhd='git reset --hard'
alias gpr='git prune'
alias gstk='git stash --keep-index -u'

# Example: gfrmmb main
gfrmmb() {
  git fetch origin "$1" && git rebase "origin/$1"
}

# random
alias updatedns='cd $HOME/code/scripts && ./updatedns-osx'
alias fixaudio='killall coreaudio' # Needs 'sudo'
alias fixpermissions='chown -R `whoami`:admin /usr/local' # Needs 'sudo'
alias rake='noglob rake' # Octopress, prevents 'zsh: no matches found' error

# keyboard shortcuts
bindkey '^[^[[C' forward-word		# [Opt-RightArrow] - move forward one word
bindkey '^[^[[D' backward-word		# [Opt-LeftArrow] - move forward one word
bindkey '^[[1;3C' forward-word		# [Opt-RightArrow] - move forward one word # tmux zsh iterm reads Opt+Arrow differently
bindkey '^[[1;3D' backward-word		# [Opt-LeftArrow] - move backward one word # tmux zsh iterm reads Opt+Arrow differently

export VISUAL='vim'
export EDITOR='subl' # https://www.sublimetext.com/docs/3/osx_command_line.html
export PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[33;1m\]\w\[\033[m\]\$ "
export CLICOLOR=1
export LSCOLORS=ExFxBxDxCxegedabagacad
alias ls='ls -GFh'

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
ZSH_THEME="robbyrussell"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

source $ZSH/oh-my-zsh.sh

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

# ssh
# export SSH_KEY_PATH="~/.ssh/dsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"

# Too Many Open Files, redfin solution to problem:
# https://docs.google.com/document/d/1L2aqVuRfqpZB4gAqLpvs_jARPFkIN1LsnOKZEylybNg/edit
ulimit -n 16000

# Redfin path stuff
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/.bin:$PATH"

# environment variable to to tell your local services where to find the secrets
export REDFIN_DATA_SECURE=/usr/local/redfin/data/secure

export JAVA_HOME='$SDKMAN_DIR/candidates/java/current'
export SDKMAN_DIR="$HOME/.sdkman"

# Initialize SDKMAN
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# SDKMAN toggle aliases
alias sdkenv_on='sed -i.bak "s/sdkman_auto_env=false/sdkman_auto_env=true/" ~/.sdkman/etc/config && rm -f ~/.sdkman/etc/config.bak && echo "SDKMAN auto_env enabled"'
alias sdkenv_off='sed -i.bak "s/sdkman_auto_env=true/sdkman_auto_env=false/" ~/.sdkman/etc/config && rm -f ~/.sdkman/etc/config.bak && echo "SDKMAN auto_env disabled"'


# https://redfin.atlassian.net/wiki/spaces/EN/pages/754843828/Slower+Connections+and+Timeouts#Corvair-Data-Timeout
export CORVAIR_DATA_TIMEOUT_MS=300000

# Source Shell Functions, Redfin Dev Setup
[ -d "$HOME/fin/bin" ] && eval "$($HOME/fin/bin/fin init -)"
[ -d "$HOME/code/fin/bin" ] && eval "$($HOME/code/fin/bin/fin init -)"
export REDFIN_MAIN=$HOME/code/main
export N_PREFIX="$HOME/n"; [[ :$PATH: == *":$N_PREFIX/bin:"* ]] || PATH+=":$N_PREFIX/bin"  # Added by n-install (see http://git.io/n-install-repo).
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm

# Redfin Corvair Build Recipes, https://redfin.atlassian.net/wiki/display/BUILD/Corvair+Build+Recipes
export CORVAIR_CONFIG="$HOME/.corvair-config.json"

# used by js-test-utils for logging in as admin
export ADMIN_LOGIN_PASSWORD="redfin47"

PATH="$HOME/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="$HOME/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"$HOME/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=$HOME/perl5"; export PERL_MM_OPT;

# Load rbenv automatically by appending the following to ~/.zshrc:
if type foobar &> /dev/null; 
	then eval "$(rbenv init -)"
fi
export PATH="$HOME/.rbenv/bin:$PATH"
export PATH="/usr/local/opt/postgresql@9.6/bin:$PATH"

export EXAMPLE_SERVICE_DB_READER_PASSWORD="sBgR6PDYdSQTCsTyHKm6WUYu"
export EXAMPLE_SERVICE_DB_WRITER_PASSWORD="fRp6xUB6PPsjd87qhc2xYSpt"
export PATH="/usr/local/sbin:$PATH"

# Support sublime text shortcut (subl), https://www.sublimetext.com/docs/command_line.html#mac
export PATH="$HOME/Dropbox/Sync/profiles/sublimetext/bin:$PATH"
export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"

# https://redfin.atlassian.net/wiki/spaces/EN/pages/583675609/Visual+Studio+Code
# Now you should be able to type the following in Terminal to open a file in VS Code:
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# https://stackoverflow.com/questions/8304169/how-to-open-a-directory-in-phpstorm-or-intellij-or-any-jetbrains-ide-from-the/41592203#41592203
# Opening files in intellij through CLI
export PATH="$PATH:/Applications/IntelliJ IDEA.app/Contents/MacOS"

# --- Homebrew (Intel Mac) ---
eval "$(/usr/local/bin/brew shellenv)"

export PATH="$HOME/.local/bin:$PATH"

export REDFIN_NPM=$HOME/code/redfin-npm