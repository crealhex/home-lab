#!/bin/bash

# Cloudflare Tunnel Setup Script
# Note: Requires a domain name added to Cloudflare

echo "=== Cloudflare Tunnel Setup ==="
echo ""
echo "Prerequisites:"
echo "  - Domain name added to Cloudflare"
echo "  - Cloudflare account"
echo ""

# Check if cloudflared is installed
if ! command -v cloudflared &> /dev/null; then
    echo "cloudflared not found. Installing..."

    # Detect architecture
    ARCH=$(uname -m)
    if [ "$ARCH" = "x86_64" ]; then
        ARCH="amd64"
    elif [ "$ARCH" = "aarch64" ]; then
        ARCH="arm64"
    fi
    
    echo "Downloading cloudflared for $ARCH..."
    wget -q https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-${ARCH}
    chmod +x cloudflared-linux-${ARCH}
    sudo mv cloudflared-linux-${ARCH} /usr/local/bin/cloudflared
    
    echo "cloudflared installed!"
else
    echo "cloudflared is already installed."
fi

echo ""
echo "Next steps:"
echo "  1. Run: cloudflared tunnel login"
echo "  2. Run: cloudflared tunnel create minecraft-server"
echo "  3. Configure ~/.cloudflared/config.yml (see TUNNELING_GUIDE.md)"
echo "  4. Run: cloudflared tunnel route dns minecraft-server minecraft.yourdomain.com"
echo "  5. Run: cloudflared tunnel run minecraft-server"
echo ""
echo "For detailed instructions, see TUNNELING_GUIDE.md"
