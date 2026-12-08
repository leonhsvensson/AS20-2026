
#!/bin/bash
#echo "=================================="
#echo " SYSTEMINFO - LINUX"
#echo "=================================="

GREEN="\033[32m"
RESET="\033[0m"

#Shows todays date and uptime 
echo "${GREEN}Date: ${RESET}" && date && echo "${GREEN}Uptime: ${RESET}" && uptime
echo ""

#Show karnel information.
echo "User: " $USER 
echo "Karnel config: " && uname -a
echo ""

#Shows current IP addresses
echo "Current local IP addresses: " && ip a
echo ""

#Show CPU info
echo "CPU info: " && lscpu | grep -E "Model name|CPU\(s\):"


