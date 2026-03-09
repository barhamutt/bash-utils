#!/bin/bash

# Arquivo-flag em /tmp - sumir ao reiniciar o PC
FLAG="/tmp/banner-showed"
# Bloco automatizado - reinicia a cada reboot
if [ ! -f "$FLAG" ]; then
    source /etc/os-release
    figlet -w 50 "welcome to Linux"
    echo " Today is - $(LC_TIME=en_US.UTF-8 date '+%A, %B %d')"
    echo "------------------------------"
    echo " [*] System: $(uname -s) $(uname -r)"
    echo " [*] Distro: $PRETTY_NAME"
    echo ""
    touch "$FLAG"
fi

# ------------------------------------------------------------
# Banner Terminal
#
# Script em Bash que exibe um banner de boas-vindas no terminal
# apenas uma vez por boot do sistema.
#
# Informações exibidas:
# - Data atual
# - Sistema (Kernel)
# - Distribuição Linux
#
# Dependências:
# - figlet
#
# Como usar:
# 1. Salve este script (ex: ~/.banner.sh)
# 2. Edite o arquivo ~/.bashrc
# 3. Adicione a linha:
#       source "$HOME/caminho/.banner.sh"
# O ~/.bashrc contém os comandos executados automaticamente
# sempre que o terminal Bash é iniciado.
#
# Autor: barhamutt
# ------------------------------------------------------------
