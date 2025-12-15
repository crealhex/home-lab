# Publishing Minecraft Server Behind CG-NAT

Since you're behind Carrier-Grade NAT (CG-NAT), traditional port forwarding won't work. Here are several solutions:

## Option 1: Cloudflare Tunnel (Free, but complex)

Cloudflare Tunnel can work, but requires more setup and has limitations.

### Prerequisites
- A domain name (can get free from Freenom, or use a subdomain)
- Cloudflare account (free tier works)

### Setup Steps

1. **Install cloudflared:**
   ```bash
   # Download cloudflared
   wget https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64
   chmod +x cloudflared-linux-amd64
   sudo mv cloudflared-linux-amd64 /usr/local/bin/cloudflared
   ```

2. **Authenticate with Cloudflare:**
   ```bash
   cloudflared tunnel login
   ```

3. **Create a tunnel:**
   ```bash
   cloudflared tunnel create minecraft-server
   ```

4. **Configure tunnel (create config file):**
   ```bash
   mkdir -p ~/.cloudflared
   nano ~/.cloudflared/config.yml
   ```
   
   Add this content:
   ```yaml
   tunnel: <tunnel-id-from-step-3>
   credentials-file: /home/warender/.cloudflared/<tunnel-id>.json
   
   ingress:
     - hostname: minecraft.yourdomain.com
       service: tcp://localhost:25565
     - service: http_status:404
   ```

5. **Route DNS:**
   ```bash
   cloudflared tunnel route dns minecraft-server minecraft.yourdomain.com
   ```

6. **Run the tunnel:**
   ```bash
   cloudflared tunnel run minecraft-server
   ```

**Note:** Cloudflare Tunnel has limitations with TCP and may not work perfectly for all Minecraft versions. Consider alternatives below.

---

## Option 2: playit.gg (Recommended - Easiest & Free)

**Best option for Minecraft servers!** Specifically designed for game servers.

### Setup Steps

1. **Download playit.gg agent:**
   ```bash
   wget https://github.com/playit-cloud/playit-agent/releases/latest/download/playit-linux-amd64
   chmod +x playit-linux-amd64
   ```

2. **Run the agent:**
   ```bash
   ./playit-linux-amd64
   ```

3. **Follow the setup:**
   - It will give you a URL to visit
   - Create a free account
   - Link your server
   - Get a public IP and port
   - Share that with players!

**Advantages:**
- ✅ Free tier available
- ✅ Works perfectly with Minecraft
- ✅ No domain needed
- ✅ Very easy setup
- ✅ Handles CG-NAT automatically

**Website:** https://playit.gg

---

## Option 3: ngrok (Free tier available)

Popular tunneling service that works well.

### Setup Steps

1. **Sign up:** https://ngrok.com (free account)

2. **Install ngrok:**
   ```bash
   wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.tgz
   tar xvzf ngrok-v3-stable-linux-amd64.tgz
   sudo mv ngrok /usr/local/bin/
   ```

3. **Authenticate:**
   ```bash
   ngrok config add-authtoken YOUR_AUTH_TOKEN
   ```

4. **Start tunnel:**
   ```bash
   ngrok tcp 25565
   ```

5. **Get the public address** from ngrok output (e.g., `0.tcp.ngrok.io:12345`)

**Note:** Free tier gives you a random address that changes each time. Paid plans give static addresses.

---

## Option 4: Tailscale (VPN Solution)

Creates a private network - players need Tailscale installed.

### Setup Steps

1. **Install Tailscale:**
   ```bash
   curl -fsSL https://tailscale.com/install.sh | sh
   sudo tailscale up
   ```

2. **Get your Tailscale IP:**
   ```bash
   tailscale ip -4
   ```

3. **Players connect using:** `tailscale-ip:25565`

**Advantages:**
- ✅ Free for personal use
- ✅ Very secure
- ✅ Works behind any NAT

**Disadvantages:**
- ❌ All players need Tailscale installed
- ❌ Not ideal for public servers

---

## Option 5: ZeroTier (Similar to Tailscale)

Another VPN solution.

1. **Sign up:** https://www.zerotier.com
2. **Create a network**
3. **Install ZeroTier on server and client machines**
4. **Join the same network**
5. **Connect using ZeroTier IP**

---

## Comparison Table

| Solution | Free? | Easy? | Public? | Best For |
|----------|-------|-------|---------|----------|
| **playit.gg** | ✅ Yes | ⭐⭐⭐⭐⭐ | ✅ Yes | **Minecraft servers** |
| **ngrok** | ✅ Limited | ⭐⭐⭐⭐ | ✅ Yes | Quick testing |
| **Cloudflare Tunnel** | ✅ Yes | ⭐⭐ | ✅ Yes | If you have a domain |
| **Tailscale** | ✅ Yes | ⭐⭐⭐⭐ | ❌ No | Private servers |
| **ZeroTier** | ✅ Yes | ⭐⭐⭐ | ❌ No | Private servers |

---

## Recommendation

**For your use case, I recommend playit.gg** because:
- It's specifically designed for game servers
- Works perfectly with Minecraft
- Free tier is generous
- No domain required
- Easiest setup
- Handles CG-NAT automatically

---

## Setting Up playit.gg (Quick Start)

1. Download the agent (see Option 2 above)
2. Run it and follow the web setup
3. Get your public address
4. Update your server.properties if needed
5. Share the address with players!

The agent needs to run alongside your Minecraft server. Consider creating a systemd service to keep it running.

