# Onion-capable Wisp server for Fly.io

One container that runs a Tor client and a wisp server. The wisp server sends
every connection through Tor (`socks5h`, so Tor resolves the .onion names).

Files: `Dockerfile`, `torrc`, `start.sh`, `fly.toml` (keep them together in one folder / repo).

## Deploy (flyctl)
1. Install flyctl and run `fly auth login` (Fly needs an account and a payment method).
2. Open `fly.toml` and change `app = "..."` to a unique name that is hard to guess.
3. In this folder run `fly launch --no-deploy --copy-config` (say no to databases), then `fly deploy`.
4. Watch `fly logs`. You want to see "Bootstrapped 100%" from Tor, then the wisp server starting.

Your address is then `wss://YOUR-APP-NAME.fly.dev/wisp/`. If that path doesn't
connect, try `wss://YOUR-APP-NAME.fly.dev/`.

## Use it
Paste the address into the "Wisp server" box in tor-browser-onion-wisp.html,
press **Test server**, then **Test Tor routing**.

## Notes and risks
- Not tested by the author. If Tor routing fails, check `fly logs` first.
- The wisp server may try to resolve hostnames itself before using the proxy;
  if `.onion` names fail with a resolve error in the logs, that is the cause.
- There is no password. Anyone who learns the address can use your server, so
  keep the app name private. You pay for the machine (about 512 MB, always on).
- You run this at your own responsibility; check Fly.io's terms and current pricing.
- This is a Tor *client*, not a relay. Whoever runs the app (you) can see which
  sites the page requests.
