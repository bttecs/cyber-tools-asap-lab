# 04 - Nessus Essentials

## Goal

Run a legal vulnerability assessment workflow against your own lab assets.

Register for Nessus Essentials from Tenable and follow the official installer steps for your OS. Tenable says Essentials is for personal, educational, and non-commercial use, with a small-IP limit.

Start service on Linux:

```bash
sudo systemctl start nessusd
sudo systemctl status nessusd --no-pager
```

Open `https://localhost:8834`.

Create a Basic Network Scan:

1. Name it `Home Lab Baseline`.
2. Target only your owned lab IP, such as `192.168.56.101`.
3. Keep discovery and safe checks enabled.
4. Launch the scan.
5. Export or screenshot the summary if your license allows it.

Record target IP, severity counts, top findings, and remediation plan. Do not scan public or employer networks without written authorization.
