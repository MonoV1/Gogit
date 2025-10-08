#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

caminhos="$HOME/Gogit/caminhos.txt"

gogit_menu() {

	caminho=$(head -n 1 "$caminhos")

	cd "$caminho"

	gogit_logo

	echo -e "Caminho atual:" "${GREEN}$caminho${NC}"
	echo
	echo "[1]: Criar um commit"
	echo "[2]: puxar atualização"
	echo "[3]: verificar status"
	echo "[4]: Mudar caminho do projeto"
	echo "[5]: Sair"
	echo
	read -p "Escolha uma opção: " opcao

	case $opcao in
		1)

		echo

		read -p "Digite uma descrição para o commit: " msg

		git add .
		git commit -m "$msg"
		git push origin main

		gogit_pergunta

		;;

		2)

		git pull origin main

		gogit_pergunta

		;;

		3)

		git status

		gogit_pergunta


		;;

		4)

		echo
		echo "[1]: Mudar"
		echo "[2]: Voltar"
		echo
		read -p "Escolha uma opção" opcao
		case $opcao in
			1)
			cd "$HOME/Gogit"
			echo
			read -p "Digite o caminho: " new_caminho
			tail -n +2 "$caminhos" > temp.txt && mv temp.txt "$caminhos"
			echo $new_caminho > $caminhos
			gogit_menu
			;;

			2) gogit_menu ;;

			*) echo -e "${RED}Invalido${NC}";;
		esac

		;;

		5)

		exit

		;;

		*)

		 echo -e "${RED}invalido${NC}"

		;;
	esac
}

verifica_arquivo() {

	if [ ! -f "$caminhos" ]; then
		touch "$caminhos"
		echo "arquivo criado"
		verifica_caminho

	else
		echo "o arquivo ja existe"
		verifica_caminho

	fi

}

verifica_caminho() {

	gogit_logo
	if [ -z "$(head -n 1 "$caminhos" 2>/dev/null)" ]; then
		echo "Seu caminho está vazio."
		echo
		read -p "Digite o caminho do seu projeto: " caminh
		echo $caminh > $caminhos
		gogit_menu
	else
		gogit_menu
	fi
}

gogit_pergunta() {
	echo
	echo "[1]: Continuar?"
	echo "[2]: Sair"
	echo
	read -p "Escolha uma opção: " opcao

	case $opcao in
		1) gogit_menu ;;

		2) exit ;;

		*)
		echo
		echo -e "${RED}invalido${NC}"
		gogit_pergunta
		;;
	esac
}


gogit_logo() {
	clear
	 echo -e "${BLUE} ██████╗  ██████╗  ██████╗ ██╗████████╗"
        echo "██╔════╝ ██╔═══██╗██╔════╝ ██║╚══██╔══╝"
        echo "██║  ███╗██║   ██║██║  ███╗██║   ██║"
        echo "██║   ██║██║   ██║██║   ██║██║   ██║"
        echo "╚██████╔╝╚██████╔╝╚██████╔╝██║   ██║"
        echo -e  " ╚═════╝  ╚═════╝  ╚═════╝ ╚═╝   ╚═╝${NC}"
	echo

}

verifica_arquivo
