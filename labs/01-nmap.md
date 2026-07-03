# 01 - Nmap

## Goal

Learn discovery, port scanning, service detection, and clean reporting.

```bash
nmap --version
mkdir -p reports/output/nmap
nmap -sV -sC -oA reports/output/nmap/localhost localhost
```

Find your host-only network range:

```bash
ip addr
```

Example lab discovery scan:

```bash
nmap -sn 192.168.56.0/24 -oA reports/output/nmap/ping-sweep
```

Scan one lab target you own:

```bash
TARGET=192.168.56.101
nmap -sV -sC --top-ports 100 -oA reports/output/nmap/lab-target "$TARGET"
```

Record target IP, open ports, service versions, unexpected services, and remediation ideas. Do not run Nmap against public IPs, school networks, work networks, or neighbors.
