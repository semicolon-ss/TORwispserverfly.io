FROM python:3.12-slim

# Tor client + tools. git is needed to install the wisp server from GitHub.
RUN apt-get update \
 && apt-get install -y --no-install-recommends tor git netcat-openbsd ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Wisp server (MercuryWorkshop/wisp-server-python, supports --proxy socks5h://...)
RUN pip install --no-cache-dir git+https://github.com/MercuryWorkshop/wisp-server-python.git

COPY torrc /etc/tor/torrc
COPY start.sh /start.sh
RUN chmod +x /start.sh \
 && mkdir -p /var/lib/tor \
 && chown -R debian-tor:debian-tor /var/lib/tor \
 && chmod 700 /var/lib/tor

EXPOSE 8080
CMD ["/start.sh"]
