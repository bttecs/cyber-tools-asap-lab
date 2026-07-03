# Cyber Tools ASAP Lab — Security & Legal Guidelines

## 🔒 Legal Disclaimer

**UNAUTHORIZED NETWORK SCANNING AND EXPLOITATION IS ILLEGAL.**

This lab is for **authorized testing only**:
- ✅ Your own home lab
- ✅ Systems you own
- ✅ CTF competitions
- ✅ Authorized penetration testing (with written permission)

**Do NOT use these tools to:**
- ❌ Scan networks you don't own
- ❌ Exploit systems without permission
- ❌ Intercept traffic on public networks
- ❌ Crack passwords on accounts you don't control
- ❌ Collect credentials from systems you don't own
- ❌ Test against production systems without explicit written authorization

**Penalties for unauthorized access:**
- Federal charges under the Computer Fraud and Abuse Act (CFAA)
- Up to 10 years in federal prison
- Fines up to $250,000
- Civil liability for damages

---

## 🛡️ Lab Safety Rules

### Rule 1: Only Scan Your Own Lab
```bash
# SAFE ✅
nmap 192.168.1.0/24  # Your home network (with permission)
nmap localhost       # Your own machine
nmap 10.0.0.0/8     # Your private lab subnet

# NOT SAFE ❌
nmap 8.8.8.8         # Google — not your system
nmap 1.1.1.1         # Cloudflare — not your system
nmap scanme.nmap.org # Without explicit permission
```

### Rule 2: Use Isolated Lab Environment
- ✅ Docker containers (included in this lab)
- ✅ Virtual machines (VirtualBox, Hyper-V)
- ✅ Dedicated physical machines
- ❌ Production systems
- ❌ Live customer environments

### Rule 3: Document Everything
- ✅ Record what you test
- ✅ Note why you tested it
- ✅ Keep findings in `reports/`
- ✅ Save timestamps

### Rule 4: Clean Up After Yourself
- ✅ Stop Docker containers: `docker compose down`
- ✅ Save evidence to `reports/`
- ✅ Delete temporary captures: `rm *.pcap`
- ✅ Don't leave tools running

### Rule 5: Never Use Real Credentials
- ✅ Use lab credentials (default: admin/admin)
- ❌ Don't test with your real password
- ❌ Don't use real API keys
- ❌ Don't use real database credentials

---

## 🔐 Protecting Your Lab

### Firewall Rules
```bash
# Block incoming scans
# (Example for Windows Firewall)
New-NetFirewallRule -DisplayName "Block RDP" `
    -Direction Inbound -Action Block -Protocol TCP -LocalPort 3389

# Block lab from accessing internet
# (Configure your router or use iptables)
```

### Network Isolation
- ✅ Lab on separate VLAN (if possible)
- ✅ Lab on separate network segment
- ✅ Lab behind NAT (no inbound from internet)
- ✅ Lab on local machine only (localhost)

### Data Protection
- ✅ Encrypt lab drive (BitLocker, FileVault)
- ✅ Encrypt evidence files (7-Zip with password)
- ✅ Secure backups (encrypted external drive)
- ✅ Delete sensitive captures after analysis

---

## ⚖️ Authorization & Documentation

### Before Testing ANY System
Get written permission that includes:
- ✅ System owner name and signature
- ✅ Exact scope: "Test Juice Shop container on 192.168.1.100"
- ✅ Timeline: "Jan 15, 2026 9:00 AM — Jan 15, 2026 5:00 PM EST"
- ✅ Testing types approved: "Port scanning, web app testing, credential testing"
- ✅ What to do if you find vulnerabilities: "Report to security@example.com"
- ✅ Indemnification: "Not liable for damage caused by testing"

**Example email to send:**
```
Subject: Authorization to Perform Security Testing

I request permission to conduct authorized security testing on the following system:

System/IP: [SPECIFY EXACTLY]
Purpose: [Learning / CTF / Authorized Pentest]
Scope: [What's included, what's NOT included]
Dates/Times: [When testing will occur]
Testing Methods: [port scanning, web app testing, vulnerability scanning, etc.]
Contact: [Your email / phone]

Testing will be limited to the specified scope and will not target:
- Systems outside the specified range
- Systems owned by others
- Production systems not explicitly listed
- Any systems beyond the documented scope

By approving this request, you authorize me to perform these specific tests.

System Owner: _____________________________
Signature: ________________________________
Date: _____________________________________
```

---

## 🚨 If You Find a Real Vulnerability

**Outside Your Lab (in production):**
1. Stop testing immediately
2. Document what you found
3. Report to the system owner
4. Do NOT exploit further
5. Do NOT share publicly (until patched)

**In Your Lab (which is fine):**
1. Document the vulnerability
2. Record it in `reports/lab-notes.md`
3. Practice fixing it
4. Use as learning material

---

## ✅ Lab Setup Verification

Before you begin, verify your lab is secure:

```bash
# 1. Lab is isolated
ping 8.8.8.8  # Should NOT work (lab is offline/isolated)

# 2. Lab containers are controlled
docker ps     # Only YOUR lab containers

# 3. No real credentials used
grep -r "password\|apiKey" .env  # Should be empty or test values

# 4. Firewall allows only lab access
netstat -an | grep LISTEN  # Only lab services, not internet-facing

# 5. Scans are logged
ls -la reports/output/nmap*  # Evidence saved
```

---

## 📋 Responsible Disclosure Policy

If you discover a vulnerability in a tool used by this lab (e.g., bug in Nmap):

1. **Check if it's already reported:** https://bugzilla.nmap.org
2. **Report responsibly:**
   - Email: The project maintainers (not social media)
   - Include: Steps to reproduce, impact, proof-of-concept
   - Allow: 90 days before public disclosure
3. **Do NOT:**
   - Post on social media
   - Share exploit code publicly
   - Demand payment
   - Publish without giving maintainers time to patch

---

## 📞 Support & Questions

| Question | Answer |
|----------|--------|
| **Can I test a friend's network?** | Only with written permission signed by the owner. Verbal permission is not enough legally. |
| **Can I test my ISP's DNS?** | No — that's not your system. Only test YOUR OWN systems. |
| **What if I break something in my lab?** | Good — that's what a lab is for. Docker containers are disposable. Restart: `docker compose down && docker compose up -d` |
| **Can I use these skills professionally?** | Yes — with written authorization from system owners. Get certified: CEH, OSCP, or similar. |
| **Where do I learn more?** | See README.md for official tool documentation. Take courses: SecurityBlue Team, TryHackMe, HackTheBox. |

---

## Legal Acknowledgment

By using this lab, you acknowledge:
- ✅ I will only scan systems I own or have written permission to test
- ✅ I understand unauthorized access is a federal crime
- ✅ I will not use these tools for illegal purposes
- ✅ I accept full responsibility for my actions
- ✅ I will follow all applicable laws and regulations

---

**Last Updated:** May 2026  
**Security Policy Version:** 1.0

⚖️ **LEGAL IS NOT NEGOTIABLE** — Test only what you own or have explicit written permission to test.
