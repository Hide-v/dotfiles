set fish_greeting

starship init fish | source
zoxide init fish | source

# Helpful aliases
alias c='clear' # but don't use this one tho! just press `CLTR+l`
alias l='eza -xh --icons=auto' # long list
alias la='eza -la --icons=auto --color-scale --group-directories-first'
alias ls='eza -x --icons=auto' # short list
alias ll='eza -xha --icons=auto --sort=name --group-directories-first' # long list all
alias ld='eza -xhD --icons=auto' # long list dirs
alias lt='eza --icons=auto --tree' # list folder as tree
alias un='$aurhelper -Rns' # uninstall package
alias up='$aurhelper -Syu' # update system/package/aur
alias pl='$aurhelper -Qs' # list installed package
alias pa='$aurhelper -Ss' # list available package
alias pc='$aurhelper -Sc' # remove unused cache
alias po='$aurhelper -Qtdq | $aurhelper -Rns -' # remove unused packages, also try > $aurhelper -Qqd | $aurhelper -Rsu --print -
alias vc='code' # gui code editor
alias fastfetch='fastfetch --logo-type kitty'

# Directory navigation shortcuts
alias ..='cd ..'
alias ...='cd ../..'
alias .3='cd ../../..'
alias .4='cd ../../../..'
alias .5='cd ../../../../..'

# Always mkdir a path (this doesn't inhibit functionality to make a single dir)
alias mkdir='mkdir -p'
alias vim='nvim'
alias v='nvim'
alias nvim="~/.config/kitty/kitty.sh"
alias voicefox="kitty-no-padding voicefox"
alias he='helix'
alias mi='sudo ~/.config/fish/scripts/reflector.sh'
alias ne='neovide &'
alias lg='lazygit'
alias yay='paru'
alias pa='paru -S'
alias pas='paru -Ss'

#  This is your file 
# Add your configurations here

# set EDITOR nvim
set EDITOR code

# set aurhelper yay
set aurhelper paru
