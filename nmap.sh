#!/usr/bin/env bash

NC='\033[0m'
BOLD='\033[1m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'

result_array=()

handle_interrupt() {
  echo -e "\n${YELLOW}--- Interrupt qabul qilindi (Ctrl+C). Yakunlash...${NC}"
  if [[ ${#result_array[@]} -gt 0 ]]; then
    echo -e "${CYAN}\nTopilgan ochiq portlar (hozirgacha):${NC}"
    printf "%b\n" "${result_array[@]}"
  else
    echo -e "${RED}Hali hech qanday ochiq port topilmadi.${NC}"
  fi
  exit 1
}
trap handle_interrupt SIGINT

banner() {
  clear
  echo -e "${MAGENTA}${BOLD}"
  cat <<'EOF'
   ____            _        _             
  |  _ \ ___  _ __| |_ __ _| | ___   __ _ 
  | |_) / _ \| '__| __/ _` | |/ _ \ / _` |
  |  __/ (_) | |  | || (_| | | (_) | (_| |
  |_|   \___/|_|   \__\__,_|_|\___/ \__, |
                                    |___/ 
        simple interactive port scanner
EOF
  echo -e "${NC}${CYAN}Author: blvckside • Mode: Interactive${NC}\n"
}

is_number() { [[ "$1" =~ ^[0-9]+$ ]]; }
valid_port() { is_number "$1" && (( $1 >= 1 && $1 <= 65535 )); }
valid_host() { [[ -n "$1" ]]; }

scanner() {
  local ipaddress="$1"
  local startingport="$2"
  local endingport="$3"

  echo -e "${BLUE}Skanerlash boshlandi: ${YELLOW}${ipaddress}${BLUE} | Portlar: ${YELLOW}${startingport}-${endingport}${NC}\n"

  local count_open=0
  local count_closed=0

  for (( port=startingport; port<=endingport; port++ )); do
    timeout 2 bash -c "echo >/dev/tcp/${ipaddress}/${port}" 2>/dev/null
    if [[ $? -eq 0 ]]; then
      echo -e " ${GREEN}[OPEN]${NC} port ${BOLD}${port}${NC} — ${CYAN}${ipaddress}${NC}"
      result_array+=("port ${port} is open at host ${ipaddress}")
      ((count_open++))
    else
      echo -e " ${RED}[CLOSED]${NC} port ${port}"
      ((count_closed++))
    fi
  done

  echo
  echo -e "${CYAN}--- Yakuniy hisobot ---${NC}"
  echo -e "${GREEN}Ochiq:${NC}  ${count_open}"
  echo -e "${RED}Yopiq:${NC} ${count_closed}"

  if [[ ${#result_array[@]} -gt 0 ]]; then
    echo -e "\n${YELLOW}Topilgan ochiq portlar:${NC}"
    printf "%b\n" "${result_array[@]}"

    local logfile="scan_results_$(date +%F_%H-%M-%S).txt"
    {
      echo "Target: ${ipaddress}"
      echo "Range:  ${startingport}-${endingport}"
      echo "Time:   $(date)"
      echo "Open ports:"
      printf "%s\n" "${result_array[@]}"
    } > "$logfile"
    echo -e "\n${BLUE}✅ Natijalar faylga saqlandi:${NC} ${logfile}"
  else
    echo -e "\n${RED}❌ Ochiq port topilmadi.${NC}"
  fi
}

main() {
  banner

  while true; do
    read -rp "Target IP /Host: " IP
    if valid_host "$IP"; then break; else echo -e "${RED}IP/host bo'sh bo'lmasin.${NC}"; fi
  done

  while true; do
    read -rp "Boshlanish porti (1-65535) " START
    if valid_port "$START"; then break; else echo -e "${RED}Noto'g'ri port. 1-65535 orasida bo'lsin.${NC}"; fi
  done

  while true; do
    read -rp "Tugash porti " END
    if valid_port "$END" && (( END >= START )); then break
    else echo -e "${RED}Noto'g'ri port oralig'i (END >= START).${NC}"; fi
  done

  echo
  scanner "$IP" "$START" "$END"
}

main

