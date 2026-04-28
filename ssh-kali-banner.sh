#!/bin/bash

# Cores do terminal
RED='\033[1;31m'
BLUE='\033[38;5;33m'
MAGENTA='\033[1;35m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
RESET='\033[0m'

# Variavel banner embutido
BANNER=$(cat << EOF
${BLUE}
 ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀                                                                                            ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀
 ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣖⣤⣶⣶⣿⠟⠉⠉⠀⠀⠀⠀⠀⠀                                                                                            ⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣖⣤⣶⣶⣿⠟⠉⠉⠀⠀⠀⠀⠀⠀
 ⠀⠀⠀⠀⣠⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣷⣶⣶⣦⣤⣀⠀⠀⠀⠀                                                                                            ⠀⠀⠀⠀⣠⠀⠀⢀⣴⣿⣿⣿⣿⣿⣿⣷⣶⣶⣦⣤⣀⠀⠀⠀⠀
 ⠀⠀⠀⢰⣿⣶⣾⣿⣿⣿⣿⣿⣿⡿⠿⣿⣿⣿⣿⣯⣍⠁⠀⠀▒█████   ████           ████   ███         █████        ███                                  ⠀⠀⠀⢰⣿⣶⣾⣿⣿⣿⣿⣿⣿⡿⠿⣿⣿⣿⣿⣯⣍⠁⠀⠀⠀
 ⠀⠀⠀⠹⣿⠻⡅⠀⣠⠉⣹⣿⠿⠛⠃⠀⢹⣿⣿⣿⣿⣷⣄⠀⠀▒███   ███▒           ▒▒███  ▒▒▒         ▒▒███        ▒▒▒                                   ⠀⠀⠀⠹⣿⠻⡅⠀⣠⠉⣹⣿⠿⠛⠃⠀⢹⣿⣿⣿⣿⣷⣄⠀⠀
 ⠀⠀⠀⢰⣄⣠⣴⠟⠁⢀⣿⠁⠀⠀⠀⣠⣿⣿⣿⣿⣿⣏⠉⠓⠀▒███  ███     ██████   ▒███  ████         ▒███        ████  ████████   █████ ████ █████ █████⠀⠀⢰⣄⣠⣴⠟⠁⢀⣿⠁⠀⠀⠀⣠⣿⣿⣿⣿⣿⣏⠉⠓⠀
 ⠀⠀⠀⠰⢿⡿⠋⠐⠿⣿⡿⣋⣤⣶⣿⣿⣿⣿⠏⣼⣿⣿⣇⠀⠀▒███████     ▒▒▒▒▒███  ▒███ ▒▒███ ███████ ▒███       ▒▒███ ▒▒███▒▒███ ▒▒███ ▒███ ▒▒███ ▒▒███ ⠀⠀⠰⢿⡿⠋⠐⠿⣿⡿⣋⣤⣶⣿⣿⣿⣿⠏⣼⣿⣿⣇⠀⠀
 ⠀⠀⠀⢀⣠⣴⣶⠞⣠⣶⣿⣿⣿⣿⣿⡿⠋⣡⣾⣿⡿⠈⢿⠀⠀▒███▒▒███     ███████  ▒███  ▒███ ▒▒▒▒▒▒▒ ▒███        ▒███  ▒███ ▒███  ▒███ ▒███  ▒▒▒█████▒ ⠀⠀⠀⢀⣠⣴⣶⠞⣠⣶⣿⣿⣿⣿⣿⡿⠋⣡⣾⣿⡿⠈⢿⠀⠀
 ⠀⠀⢈⣽⣿⠏⣰⣿⣿⣿⣿⣿⠟⠉⠀⠰⠚⠋⢁⣿⠃⠀⠀⢸⠀▒███ ▒▒███   ███▒▒███  ▒███  ▒███         ▒███      █ ▒███  ▒███ ▒███  ▒███ ▒███   ███▒▒▒███⠀⠀⢈⣽⣿⠏⣰⣿⣿⣿⣿⣿⠟⠉⠀⠰⠚⠋⢁⣿⠃⠀⠀⢸⠀
 ⠀⢠⣿⣿⢃⣼⣿⣿⣿⣿⠏⠀⡀⠀⠀⠀⠀⠀⠞⠁⠀⠀⢠⣿▒█████ ▒▒████▒▒████████ █████ █████        ███████████ █████ ████ █████ ▒▒████████ █████ █████⢠⣿⣿⢃⣼⣿⣿⣿⣿⠏⠀⡀⠀⠀⠀⠀⠀⠞⠁⠀⠀⢠⣿⠁
 ⠠⠟⣾⡏⣼⣿⣿⣿⣿⠃⣠⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⡟⠀▒▒▒▒   ▒▒▒▒  ▒▒▒▒▒▒▒▒ ▒▒▒▒▒ ▒▒▒▒▒        ▒▒▒▒▒▒▒▒▒▒▒ ▒▒▒▒▒ ▒▒▒▒ ▒▒▒▒▒   ▒▒▒▒▒▒▒▒ ▒▒▒▒▒ ▒▒▒▒▒⠠⠟⣾⡏⣼⣿⣿⣿⣿⠃⣠⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⡟⠀
 ⠀⠀⢹⡇⣿⣿⣿⣿⣿⠀⣿⣿⣷⣄⣀⠀⢀⣀⣠⣴⣿⣿⠟ ${WHITE}══════════════════════════════════════════════════════════════════════════════════════════════${RESET}${BLUE} ⢹⡇⣿⣿⣿⣿⣿⠀⣿⣿⣷⣄⣀⠀⢀⣀⣠⣴⣿⣿⠟⠀⠀
 ⠀⠀⠀⠃⢻⣿⣿⣿⣿⣆⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣁                                                                                                 ⠀⠃⢻⣿⣿⣿⣿⣆⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣟⣁ ${RESET}   
⠀⠀⠀⠀                       ${WHITE}<<${RESET} ${RED}backtrack${RESET}${WHITE}|OFFENCIVE SECURITY - the quieter you become, the more you are able to hear >>${RESET}                       
EOF
)

# Exibição
clear
sleep 0.5
echo -e "$BANNER"
echo ""
echo ""
echo ""
echo ""
echo ""
sleep 2
echo " ────────────────────────────────────────────────────── "
echo ""
sleep 0.3
echo -e "   ${WHITE}User:${RESET} ${BLUE}$(logname)${RESET} ${WHITE}| Host:${RESET} ${BLUE}$(hostname)${RESET}"
sleep 0.3
echo -e "   ${WHITE}IP:${RESET} ${MAGENTA}$(hostname -I | awk '{print $1}')${RESET}"
sleep 0.3
echo -e "   ${WHITE}Date:${RESET} ${BLUE}$(date '+%d/%m/%Y %H:%M')${RESET}"
sleep 0.3
echo -e "   ${WHITE}Uptime:${RESET} ${YELLOW}$(uptime -p)${RESET}"
echo ""
sleep 0.3
echo " ────────────────────────────────────────────────────── "

# ------------------------------------------------------------
# SSH KaliBanner
#
# Descrição:
# Script em Bash que exibe um banner customizado ao conectar via SSH.
#
# Informações exibidas:
# - Usuário e Host
# - Endereço IP
# - Data e Hora
# - Uptime do sistema
#
# Recursos:
# - ASCII Art personalizado
# - Cores ANSI (terminal)
# - Pequenos delays para efeito visual
#
# Como usar (Kali / Linux com MOTD):
#
#   1. Criar o script:               sudo nano /etc/update-motd.d/99-banner
#   2. Colar o conteúdo do banner
#   3. Dar permissão de execução:    sudo chmod +x /etc/update-motd.d/99-banner
#
#   4. (IMPORTANTE) Ajustar o MOTD padrão do sistema:     sudo nano /etc/pam.d/sshd
#       Comente ou remova a linha:    #session optional pam_motd.so noupdate
#       (Isso evita conflito com o banner padrão)
#
#   5. Atualizar manualmente (opcional):    sudo run-parts /etc/update-motd.d/ > /run/motd.dynamic
#   6. Conectar via SSH:    ssh usuario@ip
#
# Observações:
# - O banner é exibido automaticamente via PAM/MOTD
# - Se alterações não aparecerem, verifique:
#     • Permissão de execução (+x)
#     • Erros no script (bash -x)
#     • Cache em /run/motd.dynamic
# ------------------------------------------------------------
# Autor: barhamutt
# ------------------------------------------------------------