# 08 - Hashcat

## Goal

Understand offline password-audit workflow using your own intentionally created sample hash.

```bash
hashcat --version
hashcat -I
mkdir -p reports/output/hashcat
cat > reports/output/hashcat/wordlist.txt <<'WORDS'
password
Password123!
Summer2026!
CyberLab2026!
WORDS
printf 'CyberLab2026!' | sha256sum | awk '{print $1}' > reports/output/hashcat/sample.sha256
cat reports/output/hashcat/sample.sha256
```

Hash mode `1400` is raw SHA-256:

```bash
hashcat -m 1400 -a 0 reports/output/hashcat/sample.sha256 reports/output/hashcat/wordlist.txt --potfile-path reports/output/hashcat/hashcat.pot
hashcat -m 1400 reports/output/hashcat/sample.sha256 --show --potfile-path reports/output/hashcat/hashcat.pot
```

Only audit hashes you created or are explicitly authorized to test.
