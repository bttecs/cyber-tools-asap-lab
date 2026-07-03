# 06 - Impacket

## Goal

Practice Windows/SMB protocol enumeration concepts in a lab without credential dumping.

```bash
source ~/.venvs/impacket/bin/activate
python -c "import impacket; print('impacket ok')"
GetADUsers.py -h | head
smbclient.py -h | head
lookupsid.py -h | head
```

Use only a test account in your own lab:

```bash
LAB_USER='student'
LAB_PASS='Password123!'
LAB_HOST='192.168.56.102'
smbclient.py "$LAB_USER:$LAB_PASS@$LAB_HOST"
```

Inside the SMB shell:

```text
shares
use SHARE_NAME
ls
exit
```

Optional AD lab enumeration only inside your own AD lab:

```bash
GetADUsers.py LAB.LOCAL/student:'Password123!' -dc-ip 192.168.56.10 -all
lookupsid.py LAB.LOCAL/student:'Password123!'@192.168.56.10
```

Do not run credential dumping tools, remote execution tools, or password spraying against real networks.
