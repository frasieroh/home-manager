bindkey -v

# Load zim modules
export ZIM_HOME=$HOME/.zim
# Performance tweaks for zsh-users/zsh-autosuggestions
export ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20
export ZSH_AUTOSUGGEST_MANUAL_REBIND=1
[[ ! -f $ZIM_HOME/init.zsh ]] || source $ZIM_HOME/init.zsh

# Aliases and interactive env vars
alias vi=nvim
alias vim=nvim
alias ls="ls --color=always"
alias ll="ls -la --color=always"
export EDITOR=nvim
export VISUAL=nvim

setopt nopromptbang prompt{cr,percent,sp,subst}

autoload -Uz vcs_info
zstyle ':vcs_info:*' enable git p4
zstyle ':vcs_info:git*' formats "%b " 
setopt prompt_subst
precmd() { vcs_info }

PS1='%B%F{white}%n@%m %B%F{cyan}%~ %B%F{white}${vcs_info_msg_0_}%f%b'
unset RPS1

alias branches="git branch | grep oscar"
alias amend="git commit --amend --no-edit"
venv() { for d in .venv venv; do [[ -f $d/bin/activate ]] && { source $d/bin/activate; return }; done }

venv

# opencode
export PATH=/home/oscar/.opencode/bin:$PATH
