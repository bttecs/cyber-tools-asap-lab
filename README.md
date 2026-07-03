# Cyber Tools ASAP Lab

A hands-on, safe home-lab project for learning common security tools fast: Burp Suite, Nmap, Wireshark, Metasploit Framework, BloodHound, Impacket, Nessus, and Hashcat.

This project is for authorized testing, defensive learning, CTFs, and your own lab only. Do not scan, intercept, exploit, collect credentials from, or attack systems you do not own or have explicit written permission to test.

## Fastest Learning Path

| Day | Focus | Deliverable |
| --- | --- | --- |
| 1 | Lab setup, safety rules, tool install checks | Notes showing tools installed |
| 2 | Nmap discovery and service enumeration | `reports/output/nmap-baseline.md` |
| 3 | Wireshark packet capture and filters | Saved capture and protocol notes |
| 4 | Burp Suite proxy, Repeater, HTTP history | Web request/response notes |
| 5 | Nessus vulnerability scan of lab hosts | Remediation summary |
| 6 | Metasploit auxiliary modules plus Impacket protocol checks | Service validation notes |
| 7 | BloodHound sample-data analysis plus Hashcat audit demo | Attack-path and password-audit notes |

## Quick Start

```bash
cd ~/Desktop/cyber-tools-asap-lab
bash scripts/check-tools.sh
docker compose up -d
```

Open the local vulnerable web apps:

- OWASP Juice Shop: http://localhost:3000
- DVWA: http://localhost:8080

Stop the lab:

```bash
docker compose down
```

## Recommended Order

1. Read `labs/00-setup.md`
2. Complete `labs/01-nmap.md`
3. Complete `labs/02-wireshark.md`
4. Complete `labs/03-burp-suite.md`
5. Complete `labs/04-nessus.md`
6. Complete `labs/05-metasploit.md`
7. Complete `labs/06-impacket.md`
8. Complete `labs/07-bloodhound.md`
9. Complete `labs/08-hashcat.md`
10. Record findings in `reports/templates/lab-notes.md`

## Official References

- Nmap downloads and docs: https://nmap.org/download
- Wireshark install/user guide: https://www.wireshark.org/docs/wsug_html_chunked/ChapterBuildInstall.html
- Burp Suite Community Edition: https://portswigger.net/burp/communitydownload
- Metasploit Framework install docs: https://docs.rapid7.com/metasploit/installing-the-metasploit-framework/
- Nessus Essentials: https://www.tenable.com/products/nessus/nessus-essentials
- BloodHound CE quickstart: https://bloodhound.specterops.io/get-started/quickstart/community-edition-quickstart
- Impacket GitHub project: https://github.com/fortra/impacket
- Hashcat: https://hashcat.net/hashcat/

## Resume-Ready Outcomes

After finishing this lab, you can honestly say you built a local security lab, performed authorized enumeration with Nmap, analyzed traffic with Wireshark, proxied web requests with Burp Suite, ran Nessus vulnerability checks, practiced Metasploit auxiliary modules, used Impacket for SMB/AD protocol checks in a lab, explored BloodHound attack paths with sample data, and practiced offline password-audit concepts with Hashcat.
