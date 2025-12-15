#!/bin/bash

# WSL Port Forwarding Wrapper Script
# This script calls the PowerShell script from WSL

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PS_SCRIPT="$SCRIPT_DIR/port-forward.ps1"

if [ -z "$1" ]; then
    echo "Usage: $0 [enable|disable|status]"
    echo ""
    echo "  enable  - Enable port forwarding (requires Windows Admin)"
    echo "  disable - Disable port forwarding (requires Windows Admin)"
    echo "  status  - Check current status (no admin needed)"
    exit 1
fi

ACTION=$1

# Convert WSL path to Windows path
WIN_SCRIPT=$(wslpath -w "$PS_SCRIPT" 2>/dev/null || echo "$PS_SCRIPT")

# Check if we're in WSL
if [ -z "$WSL_DISTRO_NAME" ] && [ -z "$WSLENV" ]; then
    echo "Warning: This script is designed for WSL. Running PowerShell directly..."
    powershell.exe -ExecutionPolicy Bypass -File "$WIN_SCRIPT" "$ACTION"
else
    # Run PowerShell script from WSL
    powershell.exe -ExecutionPolicy Bypass -File "$WIN_SCRIPT" "$ACTION"
fi

