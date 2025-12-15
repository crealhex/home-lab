# How to Connect to Your Minecraft Server

## In Minecraft Client

1. Open Minecraft
2. Click **"Multiplayer"**
3. Click **"Add Server"** or **"Direct Connect"**
4. Enter the server address (see formats below)
5. Click **"Done"** or **"Join Server"**

---

## Server Address Formats

### Format: `IP:PORT` or just `IP` (if default port 25565)

---

## Connection Methods

### 1. Local Network (Same WiFi/Network)
**Format:** `LOCAL_IP` or `LOCAL_IP:25565`

**Example:**
- `192.168.1.100`
- `192.168.1.100:25565`

**To find your local IP:**
```bash
hostname -I
# or
ip addr
```

---

### 2. Standard Port Forwarding (Router)
**Format:** `PUBLIC_IP` or `PUBLIC_IP:25565`

**Example:**
- `123.45.67.89`
- `123.45.67.89:25565`

**Note:** If using default port 25565, you can omit `:25565`

**To find your public IP:**
- Visit: https://whatismyipaddress.com/

---

### 3. playit.gg (Recommended for CG-NAT)
**Format:** `PLAYIT_ADDRESS:PORT`

**Example:**
- `playit.gg:12345`
- `abc123.playit.gg:54321`

**How to get it:**
1. Run `./setup-playit.sh`
2. Follow the setup process
3. playit.gg will give you an address like `xxx.playit.gg:xxxxx`
4. Enter that **exact address** in Minecraft

**Important:** Always include the port number!

---

### 4. Cloudflare Tunnel
**Format:** `SUBDOMAIN.YOURDOMAIN.COM` (usually no port)

**Example:**
- `minecraft.example.com`
- `mc.mydomain.com`

**Note:** Usually no port needed, but if specified, use `:25565`

---

### 5. ngrok
**Format:** `NGROK_ADDRESS:PORT`

**Example:**
- `0.tcp.ngrok.io:12345`
- `1.tcp.ngrok.io:54321`

**Important:** 
- The address changes each time you restart ngrok (free tier)
- Always include the port number
- Get the address from ngrok's output when you start it

---

### 6. Tailscale/ZeroTier (VPN)
**Format:** `TAILSCALE_IP:25565` or `ZEROTIER_IP:25565`

**Example:**
- `100.x.x.x:25565` (Tailscale)
- `10.x.x.x:25565` (ZeroTier)

**Note:** All players need the VPN installed and connected

---

## Common Examples

| Method | What to Enter in Minecraft |
|--------|---------------------------|
| **Local Network** | `192.168.1.100` |
| **Port Forwarding** | `123.45.67.89` |
| **playit.gg** | `abc123.playit.gg:12345` |
| **Cloudflare** | `minecraft.example.com` |
| **ngrok** | `0.tcp.ngrok.io:12345` |
| **Custom Port** | `IP:PORT` (e.g., `192.168.1.100:25566`) |

---

## Troubleshooting

### "Can't connect to server"
- ✅ Check if server is running
- ✅ Verify the IP/address is correct
- ✅ Make sure port number is included (if not default 25565)
- ✅ Check firewall settings
- ✅ Verify tunnel service is running (if using one)

### "Connection timed out"
- ✅ Server might be offline
- ✅ Firewall blocking connection
- ✅ Wrong IP address
- ✅ Tunnel service not running

### "Connection refused"
- ✅ Server not started
- ✅ Wrong port number
- ✅ Server crashed

---

## Quick Test

**Test locally first:**
1. Enter `localhost` or `127.0.0.1` in Minecraft
2. If this works, your server is running correctly
3. Then try connecting from another device/network

---

## Pro Tips

1. **Save the server** in your server list for easy access
2. **Use a domain name** instead of IP (easier to remember)
3. **Keep tunnel running** - if using playit.gg/ngrok, keep it running while server is active
4. **Check server logs** if connection fails: `logs/latest.log`

