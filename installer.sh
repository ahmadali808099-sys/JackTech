
#!/bin/bash

# =====================================================
#          JACKCLOUD PREMIUM VPS INSTALLER
#          Welcome to JackCloud Cloud Hosting
# =====================================================

clear
export TERM="${TERM:-xterm}"

BLUE='\033[38;5;39m'
CYAN='\033[38;5;51m'
PURPLE='\033[38;5;135m'
GREEN='\033[38;5;46m'
WHITE='\033[1;37m'
YELLOW='\033[38;5;220m'
RED='\033[38;5;196m'
GRAY='\033[38;5;245m'
NC='\033[0m'

line() {
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Animated Intro
show_frame() {
    clear
    echo ""
    echo -e "${BLUE}               $1${NC}"
    echo ""
    echo -e "${PURPLE}            $2${NC}"
    echo ""
    echo -e "${CYAN}             $3${NC}"
    echo ""
    sleep 0.45
}

show_frame "J" "" ""
show_frame "J   C" "" ""
show_frame "J   C   K" "" ""
show_frame "JACK   C L O U D" "" ""
show_frame "JACKCLOUD" "C L O U D   H O S T I N G" ""

clear

echo ""
echo -e "${BLUE}"
echo "     ██╗ █████╗  ██████╗██╗  ██╗"
echo "     ██║██╔══██╗██╔════╝██║ ██╔╝"
echo "     ██║███████║██║     █████╔╝ "
echo "██   ██║██╔══██║██║     ██╔═██╗ "
echo "╚█████╔╝██║  ██║╚██████╗██║  ██╗"
echo " ╚════╝ ╚═╝  ╚═╝ ╚═════╝╚═╝  ╚═╝"
echo -e "${NC}"

echo -e "${CYAN}              CLOUD HOSTING${NC}"
echo ""
line
echo -e "${WHITE}         WELCOME TO JACKCLOUD HOSTING${NC}"
line
echo ""

sleep 1

# Root Check
if [ "$EUID" -ne 0 ]; then
    echo -e "${YELLOW}Please run this installer as root:${NC}"
    echo "sudo bash installer.sh"
    exit 1
fi

# OS Check
if [ ! -f /etc/os-release ]; then
    echo -e "${RED}Unsupported Operating System${NC}"
    exit 1
fi

source /etc/os-release

if ! command -v apt >/dev/null 2>&1; then
    echo -e "${RED}This installer requires Ubuntu or Debian.${NC}"
    exit 1
fi

echo -e "${BLUE}[1/3] Updating VPS Package List...${NC}"

if ! apt-get update -y; then
    echo -e "${RED}Package update failed.${NC}"
    exit 1
fi

echo ""
echo -e "${BLUE}[2/3] Installing Python3...${NC}"

if ! apt-get install -y python3 python3-pip python3-venv zip unzip sudo curl; then
    echo -e "${RED}Python installation failed.${NC}"
    exit 1
fi

echo -e "${GREEN}Python3 Installed Successfully!${NC}"

echo ""
echo -e "${BLUE}[3/3] Docker Installation${NC}"

read -r -p "Do you want to install Docker? (yes/no): " docker_choice

case "$docker_choice" in
    yes|y|YES|Y|Yes)
        echo "Installing Docker..."
        if apt-get install -y docker.io; then
            systemctl enable docker
            systemctl start docker
            echo -e "${GREEN}Docker Installed Successfully!${NC}"
        else
            echo -e "${RED}Docker Installation Failed!${NC}"
        fi
        ;;
    *)
        echo -e "${YELLOW}Docker Installation Skipped.${NC}"
        ;;
esac

# VPS Information
clear

echo ""
line
echo -e "${CYAN}          YOUR VPS INFORMATION IS HERE${NC}"
line

echo ""
echo -e "${WHITE}Hosting Name:${NC} JackCloud Cloud Hosting"
echo -e "${WHITE}Hostname:${NC} $(hostname)"
echo -e "${WHITE}Operating System:${NC} $PRETTY_NAME"
echo -e "${WHITE}Kernel:${NC} $(uname -r)"
echo -e "${WHITE}Architecture:${NC} $(uname -m)"
echo -e "${WHITE}CPU Cores:${NC} $(nproc)"
echo -e "${WHITE}CPU Model:${NC} $(lscpu | grep 'Model name' | head -1 | cut -d: -f2 | xargs)"

echo ""
echo -e "${CYAN}Your VPS RAM:${NC}"
free -h

echo ""
echo -e "${CYAN}Your VPS Disk:${NC}"
df -h /

echo ""
echo -e "${CYAN}Private / Shared IP:${NC}"
hostname -I

echo ""
echo -e "${CYAN}Public IP:${NC}"
curl -4 -s --max-time 8 https://api.ipify.org || echo "Unavailable"

echo ""
echo -e "${CYAN}VPS Uptime:${NC}"
uptime -p

echo ""
echo -e "${CYAN}Python Version:${NC}"
python3 --version

echo ""
echo -e "${CYAN}Docker Status:${NC}"
if command -v docker >/dev/null 2>&1; then
    docker --version
else
    echo "Docker Not Installed"
fi

echo ""
line
sleep 1

echo -e "${GREEN}"
echo "  Thank you for invite and bye this VPS."
echo ""
echo "  And welcome to Jack Cloud Hosting."
echo ""
echo "                  Bye Bye!"
echo -e "${NC}"

line
echo ""
