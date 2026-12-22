#ALIASES
alias lodex='codex --profile local'
alias ls='ls -lFGh'
alias mup='test `which minikube` && (minikube status || minikube start) && eval $(minikube docker-env)'
alias todos='grep -r --exclude-dir=.git/ --exclude=*.swp TODO .'
alias tython='python -m pytest --tb=auto tests/'
alias vim='nvim'
alias vimdiff='nvim -d'

#CREATE ENVIRONMENT VARIABLES
export JAVA_HOME=`/usr/libexec/java_home`
export BASH_SILENCE_DEPRECATION_WARNING=1
export EDITOR=nvim
export GOPATH=~/go
export JSII_SILENCE_WARNING_UNTESTED_NODE_VERSION=1

source $(find /Library/Developer/CommandLineTools -name 'git-prompt.sh' -type f -print -quit 2>/dev/null | perl -pe 'chomp')
export PS1='\h:\W \u$(__git_ps1)$ '

export BREW_HOME=~/Developer/homebrew

#ADD ENVIRONMENT VARIABLES TO THE PATH
export PATH=${BREW_HOME}/bin:${GOPATH}/bin:$(${BREW_HOME}/bin/brew --prefix rustup)/bin:$(${BREW_HOME}/bin/ghcup whereis bindir):${PATH}

# Created by `pipx` on 2026-07-16 19:37:44
export PATH="$PATH:/Users/Kevin/.local/bin"
eval "$(/Users/Kevin/Developer/homebrew/bin/brew shellenv)"
