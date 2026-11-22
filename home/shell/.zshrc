# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
bindkey -e
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/apokaliph/.zshrc'

autoload -Uz compinit
compinit
eval "$(starship init zsh)"
# End of lines added by compinstall
export PATH="$HOME/.local/bin:$PATH"

if [[ -z "$WAYLAND_DISPLAY" && -z "$DISPLAY" && "$(tty)" == "/dev/tty1" ]]; then
    exec niri-session
fi

alias xilinx='nix develop --no-write-lock-file github:nix-community/nix-environments#xilinx-vitis'
alias check='nix flake check ~/nix-config/'
alias rebuild='sudo nixos-rebuild switch --flake ~/nix-config#Schicksal'
alias update='nix flake update ~/nix-config/'
