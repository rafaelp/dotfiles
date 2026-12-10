# Tudo vive em zsh-profile/*.sh, carregado em ordem alfabética.
# Não adicione nada aqui: crie ou edite o arquivo do assunto (brew.sh, completion.sh, path.sh...).
if [ "$PS1" ]; then
	for resource in $HOME/dotfiles/zsh-profile/*.sh; do
		source "$resource"
	done
fi
