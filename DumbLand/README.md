# Minecraft Server Setup Guide

## What You Need to Download

### 1. Minecraft Server JAR File
Download the official Minecraft server JAR from:
- **Official**: https://www.minecraft.net/en-us/download/server
- Choose the version you want (latest recommended for beginners)

### 2. Java Runtime Environment (JRE)
Minecraft servers require Java to run:
- **Java 17 or higher** is recommended for modern Minecraft versions
- Check if you have Java: `java -version`
- Download from: https://adoptium.net/ (OpenJDK) or Oracle's website

## Quick Start Setup

### Step 1: Download the Server
1. Download `server.jar` from the official Minecraft website
2. Place it in this directory (`/home/warender/Minecraft/DumbLand`)

### Step 2: First Run
Run the server for the first time:
```bash
java -Xmx1024M -Xms1024M -jar server.jar nogui
```

This will:
- Create necessary files and folders
- Generate `eula.txt` (you'll need to accept it)
- Create `server.properties` (server configuration)

### Step 3: Accept EULA
1. Open `eula.txt` in a text editor
2. Change `eula=false` to `eula=true`
3. Save the file

### Step 4: Configure Server (Optional)
Edit `server.properties` to customize:
- `server-port=25565` (default port)
- `max-players=20`
- `online-mode=true` (set to `false` for offline/cracked clients)
- `difficulty=easy` (or normal, hard)
- `gamemode=survival` (or creative, adventure, spectator)

### Step 5: Run the Server
```bash
java -Xmx1024M -Xms1024M -jar server.jar nogui
```

Or use the provided start script: `./start.sh`

## Publishing Your Server

### For Local Network (LAN)
1. Make sure your firewall allows port 25565
2. Players on your network can connect using your local IP
3. Find your IP: `hostname -I` or `ip addr`

### For Internet Access

#### Standard Port Forwarding (if you have router access)
1. **Port Forwarding**: Forward port 25565 on your router to your server's local IP
2. **Firewall**: Allow port 25565 through your firewall
3. **Public IP**: Share your public IP (find at https://whatismyipaddress.com/)
4. **Dynamic DNS** (optional): Use a service like No-IP or DuckDNS for a domain name

#### Behind CG-NAT? (Can't port forward)
If you're behind Carrier-Grade NAT (CG-NAT), traditional port forwarding won't work. Use a tunneling service instead:

**Recommended: playit.gg** (easiest for Minecraft)
```bash
./setup-playit.sh
```
- Free tier available
- Specifically designed for game servers
- No domain required
- See `TUNNELING_GUIDE.md` for full details

**Other options:**
- **Cloudflare Tunnel**: `./setup-cloudflare-tunnel.sh` (requires domain)
- **ngrok**: Quick testing solution
- See `TUNNELING_GUIDE.md` for complete comparison and setup

### Security Considerations
- Keep `online-mode=true` to prevent unauthorized access
- Use a whitelist (`whitelist=true` in server.properties)
- Regularly update your server JAR
- Use strong passwords if setting up remote management

## Server Management

- **Stop Server**: Type `stop` in the server console or press Ctrl+C
- **View Logs**: Check `logs/latest.log`
- **Backup**: Copy the entire server directory regularly
- **Plugins** (optional): For Bukkit/Spigot/Paper servers, place `.jar` files in `plugins/` folder

## Memory Settings

Adjust memory based on your server:
- Small (1-5 players): `-Xmx1024M -Xms1024M` (1GB)
- Medium (5-10 players): `-Xmx2048M -Xms2048M` (2GB)
- Large (10+ players): `-Xmx4096M -Xms4096M` (4GB)

## Troubleshooting

- **"Can't keep up"**: Increase allocated memory or reduce view distance
- **Connection refused**: Check firewall and port forwarding
- **Out of memory**: Increase `-Xmx` value
- **Port already in use**: Change `server-port` in server.properties

