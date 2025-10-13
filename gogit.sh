#!/bin/bash

ROXO='\e[35m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
#teste
caminhos="$HOME/Gogit/caminhos.txt"



gogit_menu() {

	#pega o caminho
	caminho=$(head -n 1 "$caminhos")
	cd "$caminho"
	#pega o nome de usuário git
	GET_USER=$(git config --global user.name)
	#exibe a branch atual do usuario
	current_branch=$(git branch --show-current 2>/dev/null || git rev-parse --abbrev-ref HEAD)


	gogit_logo

	echo -e "Usuário: ${ROXO}$GET_USER${NC}"
	echo -e "Branch atual: ${YELLOW}$current_branch${NC}"
	echo
	echo -e "Caminho atual:" "${GREEN}$caminho${NC}"
	echo
	echo "[1]: Criar um commit         [x]: Sair"
	echo "[2]: Puxar atualização"
	echo "[3]: Verificar status"
	echo "[4]: Mudar caminho do projeto"
	echo "[5]: Mudar Branch"
	echo
	read -p "Escolha uma opção: " opcao
	echo



	case $opcao in
		1)

		echo

		read -p "Digite uma descrição para o commit: " msg

		git add .
		git commit -m "$msg"
		git push

		gogit_pergunta

		;;

		2)

		git pull

		gogit_pergunta

		;;

		3)

		git status

		gogit_pergunta


		;;

		4)

		echo "[1]: Mudar"
		echo "[2]: Voltar"
		echo
		read -p "Escolha uma opção: " opcao
		case $opcao in
			1)
			cd "$HOME/Gogit" #volta na pasta do programa para alterar o caminho
			echo
			read -p "Digite o caminho: " new_caminho

			#altera o caminho no arquivo caminhos.txt
			tail -n +2 "$caminhos" > temp.txt && mv temp.txt "$caminhos"
			echo $new_caminho > $caminhos
			gogit_menu
			;;

			2) gogit_menu ;;

			*) echo -e "${RED}Invalido${NC}"
			echo
			gogit_pergunta
			;;
		esac

		;;

		5)

		git branch -a
		echo
		read -p "Escolha uma branch: " branch_alvo
		echo
		git switch "$branch_alvo"

		gogit_pergunta

		;;

		x)exit
		;;

		*)

		echo -e "${RED}invalido${NC}"
		gogit_pergunta
		;;
	esac
}

verifica_arquivo() {

	if [ ! -f "$caminhos" ]; then
		touch "$caminhos" #cria o caminhos.txt se nao tiver

		verifica_caminho

	else
		verifica_caminho #passa para a proxima função se o arquivo ja existir

	fi

}

verifica_caminho() {

	gogit_logo

	#varifica se a primeria linha do arquivo caminhos.txt é vazia
	if [ -z "$(head -n 1 "$caminhos" 2>/dev/null)" ]; then
		echo "Seu caminho está vazio."
		echo
		read -p "Digite o caminho do seu projeto: " caminh
		echo $caminh > $caminhos
		verifica_credenciais
	else
		verifica_credenciais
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


verifica_credenciais() {

	#verifica se há credenciais GIT salvas
	if [ -f "$HOME/.git-credentials" ] && [ -s "$HOME/.git-credentials" ]; then
		gogit_menu

	else

		git config --global credential.helper store

		gogit_menu
	fi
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
