# source ~/.config/bashrc

export EDITOR="nvim"

PROMPT_COLOR=$'\001\e[0;90m\002'
PS1='$PROMPT_COLOR$(pwd)\n'
PS1+='$PROMPT_COLOR$\[\e[0m\] '

# Commands that should be applied only for interactive shells.
[[ $- == *i* ]] || return

HISTFILESIZE=100000
HISTSIZE=10000

alias ls="ls --color=auto -h"
alias grep="grep --color=auto -i"

shopt -s histappend
shopt -s extglob
shopt -s globstar
shopt -s checkjobs

alias zed="zeditor"
alias et="editerm"
alias lg="lazygit"

alias ssha='eval $(ssh-agent) && ssh-add -t 15m ~/.ssh/id_ed25519_animegirl'

alias todo="nvim ~/Documents/md/mainichi.md"
alias ltodo="nvim ~/Documents/md/linux.md"
alias md="yazi ~/Documents/md/"

alias mntext="
    sudo mount -t ntfs -o ro /dev/disk/by-label/SUS /mnt/sus/ ; \
    sudo mount -o ro /dev/sda3 /mnt/nixos/ ; \
"
alias unmntext="
    sudo umount /mnt/sus/ ; \
    sudo umount /mnt/nixos/ ; \
"

### NIXOS ###
# alias nxec="yazi ~/.config/nixos-config/"
#
# alias nxfu="~/.config/nixos-config/update-flake.sh"
# alias nxrt="
#     ~/.config/nixos-config/update-configuration.sh && \
#     sudo nixos-rebuild test
# "
# alias nxrs="
#     ~/.config/nixos-config/update-configuration.sh && \
#     sudo nixos-rebuild switch
# "
# alias nxrb="
#     ~/.config/nixos-config/update-configuration.sh && \
#     sudo nixos-rebuild boot
# "
#
# nix_develop_fix() {
#     if [ -f "flake.nix" ]; then
#         nix develop && return
#     fi
#
#     looking_at="$(pwd)"
#
#     while :; do
#         if [ -f "$looking_at/_flake/flake.nix" ]; then
#             nix develop $looking_at/_flake/
#         fi
#
#         [ "$looking_at" = "/" ] && break
#         looking_at=$(dirname -- "$looking_at")
#     done
# }
# alias nxd="nix_develop_fix"
