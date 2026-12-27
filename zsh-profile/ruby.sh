# Caminhos de `brew --prefix openssl@3` e `brew --prefix libyaml`, fixos para não rodar o brew a cada shell
export RUBY_CONFIGURE_OPTS="--with-openssl-dir=/opt/homebrew/opt/openssl@3 --with-libyaml-dir=/opt/homebrew/opt/libyaml"
export RUBY_YJIT_ENABLE=1
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES
case " $RUBYOPT " in
  *rubyopenssl_default_store.rb*) ;;
  *) export RUBYOPT="-r$HOME/dotfiles/.rubyopenssl_default_store.rb $RUBYOPT" ;;
esac
