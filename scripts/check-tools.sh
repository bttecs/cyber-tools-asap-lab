#!/usr/bin/env bash
set -euo pipefail

tools=(docker nmap tshark wireshark burpsuite msfconsole hashcat python3)
printf '%-16s %s\n' "TOOL" "STATUS"
printf '%-16s %s\n' "----" "------"
for tool in "${tools[@]}"; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf '%-16s found: %s\n' "$tool" "$(command -v "$tool")"
  else
    printf '%-16s missing\n' "$tool"
  fi
done
if command -v docker >/dev/null 2>&1; then
  if docker compose version >/dev/null 2>&1; then
    echo "docker compose: available"
  else
    echo "docker compose: missing or Docker is not running"
  fi
fi
python3 - <<'PY2' 2>/dev/null || true
try:
    import impacket
    print('impacket: installed for python3')
except Exception:
    print('impacket: missing for python3')
PY2
