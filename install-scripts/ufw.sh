# recommended firewall rules

base_ports=(
  22/tcp            # SSH
  12135/tcp         # existing ufw rule (AppRun app on 12134/12135)
  12135/udp
  9943:9944/tcp     # ALVR (VR streaming)
  9943:9944/udp
)

opt_ports=(
  1714:1764/tcp     # KDE Connect
  1714:1764/udp
  27031:27036/udp   # Steam Remote Play / In-Home Streaming
  27036:27037/tcp
  9295:9304/tcp     # PS5 Remote Play (Chiaki)
  9295:9304/udp
  11434/tcp         # Ollama (LAN access only)
  8889/tcp          # AppRun app on 8889
)

block_ports=(
  631/tcp           # CUPS
  5353/udp          # mDNS
  6463/tcp          # Discord RPC
)

# Close ports

# Open ports
