# Minecraft Server Setup Checklist

## Prerequisites
- [ ] Java 17 or higher installed (`java -version` to check)
- [ ] At least 1GB RAM available for the server
- [ ] Stable internet connection (for online mode)

## Download & Setup
- [ ] Download `server.jar` from https://www.minecraft.net/en-us/download/server
- [ ] Place `server.jar` in this directory
- [ ] Make start script executable: `chmod +x start.sh`
- [ ] Run the server once: `./start.sh` or `java -jar server.jar nogui`
- [ ] Accept EULA: Edit `eula.txt` and set `eula=true`

## Configuration
- [ ] Review `server.properties` settings
- [ ] Set `online-mode=true` (or `false` for offline mode)
- [ ] Configure `max-players` (default: 20)
- [ ] Set `difficulty` (easy/normal/hard)
- [ ] Set `gamemode` (survival/creative/adventure/spectator)

## Network Setup (For Publishing)
- [ ] **Local Network**: Firewall allows port 25565
- [ ] **Internet Access**: 
  - [ ] Port forwarding configured on router (port 25565)
  - [ ] Firewall allows port 25565
  - [ ] Know your public IP address
  - [ ] (Optional) Set up dynamic DNS

## Security
- [ ] Enable whitelist if needed (`whitelist=true`)
- [ ] Add trusted players to whitelist
- [ ] Keep server updated
- [ ] Use strong passwords for server management tools

## Testing
- [ ] Server starts without errors
- [ ] Can connect from same machine (localhost)
- [ ] Can connect from local network (if applicable)
- [ ] Can connect from internet (if applicable)

## Ready to Play!
Once all items are checked, your server should be ready for players!

