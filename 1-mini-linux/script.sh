#!/bin/bash

#Colors
GREEN="\033[32m"
RED="\033[31m"
RESET="\033[0m"

#echo "=================================="
#echo " SYSTEMINFO - LINUX"
#echo "=================================="

echo -e "${RED}==================================${RESET}"
echo -e "${RED}SYSTEMINFO - LINUX${RESET}"
echo -e "${RED}==================================${RESET}"

#Shows todays date
echo -e "${GREEN}Date: ${RESET}"
date
echo ""

#Shows uptime
echo -e "${GREEN}Uptime: ${RESET}" 
uptime
echo ""

#Shows user and groups
echo -e "${GREEN}User and groups${RESET}"
id 
echo ""

#User
echo -e "${GREEN}User: ${RESET}" 
echo "$USER"
echo ""

#Show karnel information.
echo -e "${GREEN}Karnel config: ${RESET}" 
uname -a
echo ""

#Shows current IP addresses
echo -e "${GREEN}Current local IP addresses: ${RESET}" 
ip a
echo ""

#Show CPU info
echo -e "${GREEN}CPU info: ${RESET}" 
lscpu | grep -E "Model name|CPU\(s\):"
echo ""

#Shows permissions for the user
echo -e "${GREEN}User permissions${RESET}"
sudo -l
echo ""

#Shows the last 20 lines in .bash_history and .zsh_history in home directories
echo -e "${GREEN}.bash_history & .zsh_history${RESET}"
cat $HOME/.bash_history | tail -n 20
cat $HOME/.zsh_history | tail -n 20
echo ""

#Shows non standard software installed
echo -e "${GREEN}Non standard software installed${RESET}"
ls /opt
