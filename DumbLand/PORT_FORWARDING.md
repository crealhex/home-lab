# Port Forwarding Commands

Run these in **Windows PowerShell as Administrator**.

## Enable Port Forwarding

```powershell
netsh interface portproxy add v4tov4 listenport=25565 listenaddress=0.0.0.0 connectport=25565 connectaddress=192.168.115.114
New-NetFirewallRule -DisplayName "Minecraft Server WSL" -Direction Inbound -LocalPort 25565 -Protocol TCP -Action Allow
```

## Disable Port Forwarding

```powershell
netsh interface portproxy delete v4tov4 listenport=25565 listenaddress=0.0.0.0
Remove-NetFirewallRule -DisplayName "Minecraft Server WSL"
```

## Check Status

```powershell
netsh interface portproxy show all
```

