#!/bin/bash
# Abre no Renew 5.0 todas as redes .rnw desta pasta.
# No macOS, basta fazer duplo clique neste ficheiro no Finder.
# Em Linux, executa-se no terminal com: bash abrir-no-renew-mac.command
#
# O script procura a raiz do repositório (a pasta que contém as pastas
# scripts e renew5.0), subindo a partir desta pasta, e chama o script
# scripts/renew-ext a partir desta pasta. O renew-ext abre o Renew com as
# redes .rnw da pasta e põe no classpath do simulador a pasta e os ficheiros
# .jar que ela contém.

PASTA="$(cd "$(dirname "$0")" && pwd)"
cd "$PASTA" || exit 1

RAIZ="$PASTA"
while [ "$RAIZ" != "/" ]; do
  if [ -f "$RAIZ/scripts/renew-ext" ] && [ -f "$RAIZ/renew5.0/de.renew.loader.jar" ]; then
    break
  fi
  RAIZ="$(dirname "$RAIZ")"
done

if [ ! -f "$RAIZ/scripts/renew-ext" ] || [ ! -f "$RAIZ/renew5.0/de.renew.loader.jar" ]; then
  echo "Não foram encontradas as pastas scripts e renew5.0 do repositório."
  read -r -p "Carregue em Enter para fechar a janela. " _
  exit 1
fi

bash "$RAIZ/scripts/renew-ext"
CODIGO=$?
if [ "$CODIGO" -ne 0 ]; then
  echo ""
  read -r -p "O Renew terminou com o código $CODIGO. Carregue em Enter para fechar a janela. " _
fi
exit "$CODIGO"
