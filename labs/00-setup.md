# 00 - Setup The Safe Lab

## Goal

Build a local-only lab so you can learn fast without touching systems you do not own.

## Rules

- Only scan `localhost`, your own VMs, or intentionally vulnerable targets.
- Keep vulnerable VMs on a host-only or NAT-only VirtualBox network.
- Do not bridge vulnerable VMs to public Wi-Fi or production networks.
- Take VM snapshots before risky labs.
- Store notes and screenshots in `reports/output/`.

## Recommended Machines

- Host: Windows with Docker Desktop and VirtualBox.
- Attacker VM: Kali Linux or Ubuntu.
- Target apps: OWASP Juice Shop and DVWA from `docker-compose.yml`.
- Optional vulnerable VM: Metasploitable 2 on host-only networking.
- Optional AD lab: Windows Server plus Windows client snapshots for BloodHound practice.

## Install Base Packages On Kali Or Ubuntu

```bash
sudo apt update
sudo apt install -y nmap wireshark tshark curl wget git python3 python3-pip hashcat
```

Install Impacket in a Python virtual environment:

```bash
python3 -m venv ~/.venvs/impacket
source ~/.venvs/impacket/bin/activate
pip install --upgrade pip
pip install impacket
```

Install Metasploit on Kali:

```bash
sudo apt update
sudo apt install -y metasploit-framework
msfconsole --version
```

Start local web targets:

```bash
docker compose up -d
docker compose ps
curl -I http://localhost:3000
curl -I http://localhost:8080
```

Create notes:

```bash
mkdir -p reports/output
cp reports/templates/lab-notes.md reports/output/day-1-notes.md
```
