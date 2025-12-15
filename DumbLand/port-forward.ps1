# Minecraft Server Port Forwarding Script for WSL
# Run this script as Administrator in PowerShell

param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("enable", "disable", "status")]
    [string]$Action
)

$WSL_IP = "192.168.115.114"
$PORT = 25565

function Enable-PortForward {
    Write-Host "Enabling port forwarding for Minecraft server..." -ForegroundColor Green
    
    # Remove existing rule if it exists
    netsh interface portproxy delete v4tov4 listenport=$PORT listenaddress=0.0.0.0 2>$null
    
    # Add port forwarding rule
    netsh interface portproxy add v4tov4 listenport=$PORT listenaddress=0.0.0.0 connectport=$PORT connectaddress=$WSL_IP
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Port forwarding enabled: Windows:$PORT -> WSL $WSL_IP:$PORT" -ForegroundColor Green
    } else {
        Write-Host "Failed to enable port forwarding. Make sure you're running as Administrator." -ForegroundColor Red
        exit 1
    }
    
    # Add firewall rule if it doesn't exist
    $firewallRule = Get-NetFirewallRule -DisplayName "Minecraft Server WSL" -ErrorAction SilentlyContinue
    if (-not $firewallRule) {
        New-NetFirewallRule -DisplayName "Minecraft Server WSL" -Direction Inbound -LocalPort $PORT -Protocol TCP -Action Allow | Out-Null
        Write-Host "Firewall rule added." -ForegroundColor Green
    } else {
        Write-Host "Firewall rule already exists." -ForegroundColor Yellow
    }
}

function Disable-PortForward {
    Write-Host "Disabling port forwarding for Minecraft server..." -ForegroundColor Yellow
    
    # Remove port forwarding rule
    netsh interface portproxy delete v4tov4 listenport=$PORT listenaddress=0.0.0.0 2>$null
    
    if ($LASTEXITCODE -eq 0 -or $LASTEXITCODE -eq 1) {
        Write-Host "Port forwarding disabled." -ForegroundColor Green
    }
    
    # Remove firewall rule
    Remove-NetFirewallRule -DisplayName "Minecraft Server WSL" -ErrorAction SilentlyContinue
    Write-Host "Firewall rule removed." -ForegroundColor Green
}

function Show-Status {
    Write-Host "Checking port forwarding status..." -ForegroundColor Cyan
    Write-Host ""
    
    $rules = netsh interface portproxy show all
    if ($rules -match "$PORT") {
        Write-Host "Port forwarding is ENABLED" -ForegroundColor Green
        Write-Host $rules
    } else {
        Write-Host "Port forwarding is DISABLED" -ForegroundColor Red
    }
    
    Write-Host ""
    $firewallRule = Get-NetFirewallRule -DisplayName "Minecraft Server WSL" -ErrorAction SilentlyContinue
    if ($firewallRule) {
        Write-Host "Firewall rule: ENABLED" -ForegroundColor Green
    } else {
        Write-Host "Firewall rule: DISABLED" -ForegroundColor Red
    }
}

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin -and $Action -ne "status") {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

# Execute action
switch ($Action) {
    "enable" { Enable-PortForward }
    "disable" { Disable-PortForward }
    "status" { Show-Status }
}

