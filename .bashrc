#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \w]\$ '

# Remember to always run ". ~/.bashrc" after every change in this file
# 	except if using alias "brc-edit"

# -=-=-=-=-=- CUSTOM CONFIGS -=-=-=-=-=-

# -- AUTO LIST WHEN CD'ING
cd() {
    builtin cd "$@" && ls
}

# -- AUTOCOMPLETE CASE INSENTIVIE
bind -s 'set completion-ignore-case on'

#--STARSHIP
eval "$(starship init bash)"

#--IGNORE REPEATED COMMANDS ON BASH HISTORY
export HISTCONTROL=ignoreboth

#--GIT
alias g="git"
alias gs="git status"
alias gcmt="git commit -m"
alias ga.="git add ."


# -=-=-=-=-=- CUSTOM ALIASES -=-=-=-=-=-

#--PC
alias jaja_descansar="shutdown -h now"
alias hypr-edit="nano ~/.config/hypr/hyprland.conf"
alias brc-edit="nano ~/.bashrc && . ~/.bashrc"

#--SCRIPTS
alias cpp-compilerun=". /home/gab/tools/scripts/cpp-compilerun.sh"

#--TERMINAL SHORTCUTS
alias 12="clear"
alias 21="exit"
alias la="ls -la"
alias l1="tree -L 1"
alias l2="tree -L 2"
alias l3="tree -L 3"

#--APPS
alias code="code-oss 2>/dev/null"
alias restartopenlinkhub="systemctl restart openlinkhub"

#--HYPRLAND
alias grep-hyprclassname="hyprctl clients | grep class"

#--PYTHON
alias activatevenv="source venv/bin/activate"

#--DOCKER
alias dk="docker-compose"
alias sail='[ -f sail ] && bash sail || bash vendor/bin/sail'
alias dceapa="docker compose exec app php artisan"

#--ADDED BY ADD-ALIAS SCRIPT
alias add-alias=". /home/gab/tools/scripts/create-alias.sh"

