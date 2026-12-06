#!/bin/sh
set -e

echo "Starting Tor..."
( runuser -u debian-tor -- tor -f /etc/tor/torrc 2>&1 | tee /tmp/tor.log ) &

# Wait until Tor has finished bootstrapping (max ~3 minutes)
i=0
until grep -q "Bootstrapped 100%" /tmp/tor.log 2>/dev/null; do
  i=$((i + 1))
  if [ "$i" -gt 180 ]; then
    echo "WARNING: Tor did not report 100% bootstrap after 180s. Starting the wisp server anyway."
    break
  fi
  sleep 1
done
echo "Tor ready (or timed out). Starting wisp server on :8080 via socks5h://127.0.0.1:9050"

exec python3 -m wisp.server \
  --host 0.0.0.0 \
  --port 8080 \
  --threads 1 \
  --proxy socks5h://127.0.0.1:9050 \
  --block-udp \
  --log-level info
