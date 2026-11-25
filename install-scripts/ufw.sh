#!/usr/bin/env bash
# Recommended firewall rules

base_ports=(22/tcp 12135/tcp 12135/udp 9943:9944/tcp 9943:9944/udp)
opt_ports=(1714:1764/tcp 1714:1764/udp 27031:27036/udp 27036:27037/tcp 9295:9304/tcp 9295:9304/udp)
block_ports=(631/tcp 5353/udp 6463/tcp)

# Close ports
echo "Securing ports: "
for port in "${block_ports[@]}"; do
  echo "  [block] $port"
  ufw deny "$port" >/dev/null
done
echo "Ports Secured"

# Open ports
echo " "
echo "Enabling Ports: "
for port in "${base_ports[@]}"; do
  echo "  [open]  $port"
  ufw allow "$port" >/dev/null
done
echo "Ports Enabled"

echo " "
echo "Enable Optional Ports: "
for port in "${opt_ports[@]}"; do
    echo "  [open]  $port (optional)"
done

echo "Optional ports:"
for port in "${opt_ports[@]}"; do
  echo "  [opt]   $port"
done

read -rp "Open optional ports as well? (Y/n) " choice
if [[ -z "$choice" || "$choice" =~ ^[Yy]$ ]]; then
  echo "Enabling Optional Ports."
  for port in "${opt_ports[@]}"; do
    ufw allow "$port" >/dev/null
  done
  echo "Optional ports enabled"
fi
