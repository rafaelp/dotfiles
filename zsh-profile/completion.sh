# Completions num lugar só: primeiro o fpath, depois um único compinit,
# depois o que depende de compdef/complete. Arquivos carregados depois deste
# (ngrok.sh, wt.sh) também usam compdef.

fpath=(
  "$HOME/.local/share/zsh/site-functions"  # sentry, copilot
  "$HOME/.docker/completions"              # Docker Desktop
  $fpath
)
[[ -d /opt/homebrew/share/zsh-completions ]] && fpath=(/opt/homebrew/share/zsh-completions $fpath)

autoload -Uz compinit && compinit
autoload -U +X bashcompinit && bashcompinit

complete -o nospace -C /opt/homebrew/bin/terraform terraform
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"
[ -s "$HOME/.clauth/completions/clauth.zsh" ] && source "$HOME/.clauth/completions/clauth.zsh"
