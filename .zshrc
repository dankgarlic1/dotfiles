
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
