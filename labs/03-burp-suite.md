# 03 - Burp Suite

## Goal

Proxy your browser through Burp Suite Community Edition and manually inspect web traffic.

```bash
docker compose up -d juice-shop
```

Open `http://localhost:3000`.

Set browser proxy:

```text
Host: 127.0.0.1
Port: 8080
```

In Burp:

1. Open Proxy > Intercept.
2. Turn intercept off for normal browsing.
3. Browse Juice Shop.
4. Review Proxy > HTTP history.
5. Send one request to Repeater.
6. Change a harmless parameter and send again.

Command-line verification:

```bash
curl -x http://127.0.0.1:8080 http://localhost:3000
```

Only proxy apps you own or intentionally vulnerable training apps.
