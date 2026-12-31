#!/bin/bash

# Apply IP blocklists to ipset + iptables INPUT DROP rule.
# all ips are taken from ip-to-ban.txt file skipping commented lines and empty lines
IP_BLOCKLIST_FILE="ip-to-ban.txt"

set -euo pipefail

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || { echo "[ERROR] Missing required command: $1" >&2; exit 1; }
}
need_cmd ipset
need_cmd iptables

SET_NAME="antispam_it_ext_block"

IPSET_EXISTS=$(ipset list -n | grep -w "$SET_NAME" || true)
if [[ -z "$IPSET_EXISTS" ]]; then
  ipset create "$SET_NAME" hash:net family inet hashsize 1024 maxelem 65536
fi

# Apply the IP blocklist to iptables INPUT DROP rule
while IFS= read -r ip; do
  [[ -z "$ip" || "$ip" =~ ^# ]] && continue
  ipset add "$SET_NAME" "$ip" 2>/dev/null || true
done < "$IP_BLOCKLIST_FILE"

iptables -C INPUT -m set --match-set "$SET_NAME" src -j DROP 2>/dev/null || \
iptables -I INPUT -m set --match-set "$SET_NAME" src -j DROP