export EDITOR=nvim
export PATH="/home/nex/.ghcup/bin:$PATH"
export QT_QPA_PLATFORMTHEME="qt6ct"

if status is-interactive
    set fish_greeting
    bind (printf '\e[1;5D') backward-bigword
    bind (printf '\e[1;5C') forward-bigword

    if command -q starship
      # starship init fish | source
    end

    if command -q zoxide
      zoxide init --cmd cd fish | source
    end

    alias v='$EDITOR'
    alias vh='$EDITOR .'
    
    alias ..='cd ..'
    alias ...='cd ...'
    
    alias sudoe='sudo -E -s'
    
    alias cl='find . -type f -exec wc -l {} +'
    
    alias s='yay -Ss'
    alias i='yay -S'
    alias u='yay -Syu'

    if command -q bat
      alias cat="bat"
    end
    
    if command -q eza
      alias la='eza -la --icons=auto --git'
      alias tree='eza -T'
    end
    
    if command -q git
      alias gs='git status'
      alias gd='git diff'
      alias gds='git diff --staged'
      alias gr='git restore'
      alias grs='git restore --staged'
      alias gb='git branch'
      alias gc='git commit'
      alias ga='git add'
      alias glo='git log --oneline'
      alias gbc='git branch --show-current'
      alias qo='qutebrowser -- :open'
    end
    
    if command -q neomutt
      alias nm='TERM=xterm-direct neomutt'
    end


    cat ~/.local/state/caelestia/sequences.txt 2> /dev/null
end

# Random stuff
function frombin
  echo 'obase=10;ibase=2;'$argv[1] | bc
end

function tobin
  echo 'obase=2;ibase=10;'$argv[1] | bc
end

function fromhex
  echo 'obase=10;ibase=16;'$argv[1] | bc
end

function tohex
  echo 'obase=16;ibase=10;'$argv[1] | bc
end

