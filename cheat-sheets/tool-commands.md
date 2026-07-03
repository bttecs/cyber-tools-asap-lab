# Tool Command Cheat Sheet

## Nmap

```bash
nmap -sn 192.168.56.0/24
nmap -sV -sC --top-ports 100 192.168.56.101
nmap -oA reports/output/nmap/target 192.168.56.101
```

## Wireshark / TShark

```bash
tshark -D
sudo tshark -i eth0 -a duration:60 -w reports/output/wireshark/capture.pcapng
```

## Burp Suite

```bash
curl -x http://127.0.0.1:8080 http://localhost:3000
```

## Nessus

```bash
sudo systemctl start nessusd
sudo systemctl status nessusd --no-pager
```

## Metasploit

```text
msfconsole
workspace -a home-lab
use auxiliary/scanner/http/title
set RHOSTS 192.168.56.101
run
services
```

## Impacket

```bash
smbclient.py 'student:Password123!@192.168.56.102'
GetADUsers.py LAB.LOCAL/student:'Password123!' -dc-ip 192.168.56.10 -all
lookupsid.py LAB.LOCAL/student:'Password123!'@192.168.56.10
```

## BloodHound

```bash
wget https://github.com/SpecterOps/bloodhound-cli/releases/latest/download/bloodhound-cli-linux-amd64.tar.gz
tar -xvzf bloodhound-cli-linux-amd64.tar.gz
./bloodhound-cli install
./bloodhound-cli resetpwd
./bloodhound-cli update
```

## Hashcat

```bash
hashcat --version
hashcat -m 1400 -a 0 sample.sha256 wordlist.txt
hashcat -m 1400 sample.sha256 --show
```
