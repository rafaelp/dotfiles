# https://github.com/MateiSirbu/zsh-prompt-git-info
# Needs to install BlexMono NF from https://github.com/ryanoasis/nerd-fonts
#
# O prompt roda em todo shell de todo pane do herdr, então só o vcs_info chama o git.
# Sem o gancho de arquivos não rastreados (era um `git status --porcelain` completo por prompt)
# e o ícone da pasta reaproveita o resultado do vcs_info em vez de chamar `git rev-parse`.

autoload -Uz vcs_info
precmd () { vcs_info }
setopt prompt_subst

zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' get-revision true
zstyle ':vcs_info:*' unstagedstr '*'
zstyle ':vcs_info:*' stagedstr '+'
zstyle ':vcs_info:*' formats $'\Uf418 %b%c%u \Uf417 %.7i '
zstyle ':vcs_info:*' actionformats $'\Uf418 %b%c%u (%a) \Uf417 %.7i '

show_folder_glyph () {
    if [[ -n $vcs_info_msg_0_ ]]; then
        printf $''; # it's a Git repository
    else
        printf $''; # it isn't
    fi
}

PS1=$'%{%F{green}%}%n %{%F{cyan}%}$(show_folder_glyph) %1~ %{%F{yellow}%}\$vcs_info_msg_0_%{%f%}%# '
