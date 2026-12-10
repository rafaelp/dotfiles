if [ "$PS1" ]; then
	for resource in $HOME/dotfiles/zsh-profile/*; do
		source "$resource"
	done
fi
autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# Added by git-ai installer on Seg  9 Fev 2026 16:00:46 -03
export PATH="/Users/rafael/.git-ai/bin:$PATH"
export PATH="/opt/homebrew/opt/binutils/bin:$PATH"

# Added by Antigravity
export PATH="/Users/rafael/.antigravity/antigravity/bin:$PATH"

if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi

# Task Master aliases added on 04/06/2026
alias tm='task-master'
alias taskmaster='task-master'

# gws multi-account (gws sem alias = Kobana, usado por scripts/skills)
alias gws-kobana='GOOGLE_WORKSPACE_CLI_CONFIG_DIR="$HOME/.config/gws" gws'   # rafael.lima@kobana.com.br
alias gws-personal='GOOGLE_WORKSPACE_CLI_CONFIG_DIR="$HOME/.config/gws-personal" gws'
alias gws-adm='GOOGLE_WORKSPACE_CLI_CONFIG_DIR="$HOME/.config/gws-adm" gws'   # contato@rafael.adm.br
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"

# direnv — auto-load .envrc (1Password secrets for kobana-billing etc.)
eval "$(direnv hook zsh)"

# sentry
fpath=("/Users/rafael/.local/share/zsh/site-functions" $fpath)

# specs paralelos do kobana-app (config local, não versionada)
[ -f "$HOME/.config/kobana/parallel-specs.zsh" ] && source "$HOME/.config/kobana/parallel-specs.zsh"

# bun completions
[ -s "/Users/rafael/.bun/_bun" ] && source "/Users/rafael/.bun/_bun"

# clauth completions
source "/Users/rafael/.clauth/completions/clauth.zsh"


# Added by Antigravity CLI installer
export PATH="/Users/rafael/.local/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/rafael/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions
