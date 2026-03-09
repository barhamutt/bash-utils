#!/bin/bash

# Função para verificar e instalar programas
check_install () {
    if ! command -v "$1" &> /dev/null; then
        echo "[INFO] $1 is not installed."
        read -p "Install $1 now? (y/n): " choice

        if [[ "$choice" =~ ^[Yy]$ ]]; then
            if [[ "$1" == "yt-dlp" ]]; then
                echo "[INFO] Installing yt-dlp..."
                sudo curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp \
                -o /usr/local/bin/yt-dlp
                sudo chmod a+rx /usr/local/bin/yt-dlp
            else
                echo "[INFO] Installing $1..."
                sudo apt update
                sudo apt install -y "$1"
            fi
        else
            echo "[ERROR] $1 is required to run this script."
            exit 1
        fi
    else
        # Se for o yt-dlp, oferecer update
        if [[ "$1" == "yt-dlp" ]]; then
            read -p "Check for yt-dlp updates? (y/n): " update_choice

            if [[ "$update_choice" =~ ^[Yy]$ ]]; then
                echo "[INFO] Updating yt-dlp..."
                yt-dlp -U
            fi
        fi
    fi
}

# Checar dependências obrigatórias
check_install yt-dlp
check_install figlet

# Diretorio onde ficarão os arquivos baixados
DOWNLOAD_DIR="$HOME/Downloads"

# banner
clear
echo " ================================="
figlet -f small "   yt - dlp"
echo " ================================="

# loop do programa
while true; do
    #Opções de entrada
    echo ""
    echo "Choose option to start your download:"
    echo "1) Video(.mp4)"
    echo "2) Music(.mp3)"
    echo "3) Video playlist"
    echo "4) Music Playlist"
    echo "5) Exit"
    echo ""
    read -p "Option: " option

    # Switch Case para opções de entrada
    case $option in
    1)
        read -p "Video URL: " url
        [[ -z "$url" ]] && echo "URL cannot be empty." && continue
        if yt-dlp -f "bv*+ba/b" --merge-output-format mp4 -o "$DOWNLOAD_DIR/%(title)s.%(ext)s" "$url"; then
            echo ""
            echo "[SUCCESS] Download completed !"
        else
            echo ""
            echo "[ERROR] Download failed !"
        fi
        read -p "Press Enter to continue..."
        ;;
    2)
        read -p "Music URL: " url
        [[ -z "$url" ]] && echo "URL cannot be empty." && continue
        if yt-dlp -x --audio-format mp3 --embed-metadata --embed-thumbnail -o "$DOWNLOAD_DIR/%(title)s.%(ext)s" "$url"; then
            echo ""
            echo "[SUCCESS] Download completed !"
        else
            echo ""
            echo "[ERROR] Download failed !"
        fi
        read -p "Press Enter to continue..."
        ;;
    3)
        read -p "Playlist URL: " url
        [[ -z "$url" ]] && echo "URL cannot be empty." && continue
        if yt-dlp -f "bv*+ba/b" --merge-output-format mp4 -o "$DOWNLOAD_DIR/%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s" "$url"; then
            echo ""
            echo "[SUCCESS] Download completed !"
        else
            echo ""
            echo "[ERROR] Download failed !"
        fi
        read -p "Press Enter to continue..."
        ;;
    4)
        read -p "Playlist URL: " url
        [[ -z "$url" ]] && echo "URL cannot be empty." && continue
        if yt-dlp -x --audio-format mp3 --embed-metadata --embed-thumbnail --yes-playlist -o "$DOWNLOAD_DIR/%(playlist)s/%(playlist_index)s - %(title)s.%(ext)s" "$url"; then
            echo ""
            echo "[SUCCESS] Download completed !"
        else
            echo ""
            echo "[ERROR] Download failed !"
        fi
        read -p "Press Enter to continue..."
        ;;
    5)
        echo "Exiting..."
        exit
        ;;
    *)
        echo "Invalid option"
        ;;
    esac
done

# ------------------------------------------------------------
# Downloader CLI com yt-dlp
#
# Script interativo em Bash para baixar vídeos ou músicas
# utilizando o yt-dlp.
#
# Funcionalidades:
# - Download de vídeo único (MP4)
# - Download apenas do áudio (MP3)
# - Download de playlists de vídeo
# - Download de playlists de música
# - Verificação automática de dependências
# - Instalação automática do yt-dlp e figlet
#
# Dependências:
# - yt-dlp
# - figlet
#
# Autor: barhamutt
# ------------------------------------------------------------
