nmap-tool - README

Overview
This tool is a lightweight Bash-based wrapper built to simplify and automate common Nmap scanning tasks. It provides fast, clean, and user-friendly network reconnaissance for penetration testing, CTF challenges, and system auditing. The script streamlines Nmap usage by offering preset scan modes and customizable options.

Features
- Simple Bash-based Nmap automation
- Quick scan and full scan modes
- Custom flags support
- Clean, readable output
- Ideal for CTF, pentesting, and network auditing
- Easy to modify and extend

Requirements
- Bash
- Nmap installed on the system

Installation
1. Clone the repository:
   git clone https://github.com/yourusername/nmap-tool.git

2. Enter the directory:
   cd nmap-tool

3. Give executable permission:
   chmod +x nmap.sh

Usage
# Quick scan
./nmap.sh -q target.com

# Full scan
./nmap.sh -f target.com

# Custom scan with additional flags
./nmap.sh -u target.com -o "-A -T4"

Options
-q, --quick       Quick scan mode
-f, --full        Full scan mode
-u, --url         Target IP or domain
-o, --options     Custom Nmap flags
-h, --help        Show help menu

Disclaimer
Use this tool only for legal and authorized security testing. Unauthorized scanning is prohibited by law.

Author
Rustamov Abubakrsiddiq
