
export PATH="$HOME/Library/Python/3.9/bin:$PATH"
export PATH="$PATH:/Applications/Docker.app/Contents/Resources/bin"
export PATH="/opt/homebrew/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/harshitraizada/.lmstudio/bin"
# End of LM Studio CLI section


# bun completions
[ -s "/Users/harshitraizada/.bun/_bun" ] && source "/Users/harshitraizada/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

. "$HOME/.local/bin/env"

# Added by Antigravity IDE
export PATH="/Users/harshitraizada/.antigravity-ide/antigravity-ide/bin:$PATH"
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"
export JAVA_HOME="/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home"
export PATH="$JAVA_HOME/bin:$PATH"
# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="robbyrussell"

plugins=(git)

source $ZSH/oh-my-zsh.sh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
alias cliproxy='cd $HOME/Downloads/CLIProxyAPI_7.2.152_darwin_aarch64 && ./cli-proxy-api'
alias tfrappe='frappe-workspace'
alias dot='git --git-dir=$HOME/dotfiles/ --work-tree=$HOME'
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"

# tab completion for the dot alias works like git
compdef dot='git'

# default editor
export EDITOR="nvim"
export VISUAL="nvim"

# tool settings
export BAT_THEME="Dracula"
export FZF_DEFAULT_COMMAND='rg --files --follow'

# aliases
alias vim=nvim
alias v=nvim
alias ls=eza
alias tree="eza -T"

# search with rg and open the hits in nvim
vrg() {
  local out
  out=$(mktemp) || return
  rg --vimgrep "$@" > "$out" && nvim -q "$out" +copen
  rm -f "$out"
}

# unpack an archive of any type
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2|*.tbz2) tar xvjf "$1" ;;
      *.tar.gz|*.tgz)   tar xvzf "$1" ;;
      *.tar.xz|*.tar)   tar xvf "$1" ;;
      *.bz2)            bunzip2 "$1" ;;
      *.gz)             gunzip "$1" ;;
      *.zip)            unzip "$1" ;;
      *.zst)            unzstd "$1" ;;
      *.7z)             7z x "$1" ;;
      *) echo "'$1' cannot be extracted" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# private settings, not in the repo
[ -f ~/.aliases ] && source ~/.aliases
