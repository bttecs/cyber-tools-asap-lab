# 07 - BloodHound

## Goal

Learn Active Directory attack-path analysis using BloodHound CE sample data first.

Official quickstart pattern:

```bash
wget https://github.com/SpecterOps/bloodhound-cli/releases/latest/download/bloodhound-cli-linux-amd64.tar.gz
tar -xvzf bloodhound-cli-linux-amd64.tar.gz
./bloodhound-cli install
```

Save the generated admin password, then open `http://localhost:8080/ui/login`.

Use sample data first:

1. Log in to BloodHound CE.
2. Download the official AD sample data from the BloodHound quickstart.
3. Use Quick Upload to ingest the ZIP file.
4. Search for `user:bob`.
5. Pathfind from `BOB@PHANTOM.CORP` to `ADMINISTRATORS@PHANTOM.CORP`.

Only collect real data from an AD lab you own. From a domain-joined Windows system, BloodHound docs show SharpHound CE can be run as:

```text
SharpHound.exe
```

Record the data source, interesting path, risk summary, and defensive fix.
