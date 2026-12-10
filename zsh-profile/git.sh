# git do Homebrew no lugar de /usr/bin/git. O /usr/bin/git passa pelo xcrun, que logo após o boot
# (ou um update do macOS) dispara um xcodebuild por chamada; com os panes do herdr subindo juntos
# isso virou centenas de xcodebuild travando o LaunchServices no login.
# A fórmula fica sem link porque o `scalar` dela conflita com /opt/homebrew/bin/scalar (@scalar/cli),
# então o diretório entra logo depois de /opt/homebrew/bin, sem passar na frente do scalar do npm.
if [[ -x /opt/homebrew/opt/git/bin/git ]]; then
  _brew_bin_index=${path[(i)/opt/homebrew/bin]}
  if (( _brew_bin_index <= $#path )); then
    path[$_brew_bin_index]=(/opt/homebrew/bin /opt/homebrew/opt/git/bin)
  else
    path=(/opt/homebrew/opt/git/bin $path)
  fi
  unset _brew_bin_index
fi

alias gbl="git branch"
alias gb="git branch -a"
alias gc="git commit -a"
alias gd="git diff | mate"
alias gl="git pull"
alias rgl="git pull --rebase"
alias gp="git push"
alias gta="git status"
alias gr="git reset --hard"
alias grc="git remote prune origin"
alias ga="git add ."
alias gm="git checkout master"
