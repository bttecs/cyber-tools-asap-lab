# 05 - Metasploit Framework

## Goal

Use Metasploit safely for discovery and validation in an isolated lab.

```bash
msfconsole --version
msfconsole
```

Inside `msfconsole`:

```text
workspace -a home-lab
help
search type:auxiliary scanner http
use auxiliary/scanner/http/title
set RHOSTS 192.168.56.101
run
services
exit
```

Import Nmap results:

```bash
nmap -sV -oX reports/output/nmap/lab-target.xml 192.168.56.101
```

Inside `msfconsole`:

```text
db_import reports/output/nmap/lab-target.xml
hosts
services
```

Keep this lab to auxiliary scanners and intentionally vulnerable lab systems. Do not use payloads or exploit modules against real systems without explicit written authorization.
