# Carregado em todo processo Ruby via RUBYOPT (zsh-profile/ruby.sh).
# Se a lib do OpenSSL sumir (ex.: `brew upgrade openssl@3` trocando o keg),
# não derruba todo processo Ruby: só pula o ajuste do cert store.
begin
  require "openssl"
  s = OpenSSL::X509::Store.new.tap(&:set_default_paths)
  OpenSSL::SSL::SSLContext.send(:remove_const, :DEFAULT_CERT_STORE) rescue nil
  OpenSSL::SSL::SSLContext.const_set(:DEFAULT_CERT_STORE, s.freeze)
rescue LoadError => e
  warn "[rubyopenssl_default_store] openssl indisponível, cert store padrão não ajustado: #{e.message.lines.first.strip}" if $stderr.tty?
end
