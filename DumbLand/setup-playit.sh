#!/bin/bash

# playit.gg Setup Script for Minecraft Server
# This script downloads and sets up playit.gg tunnel

echo "=== playit.gg Setup for Minecraft Server ==="
echo ""

# Check if playit already exists
if [ -f "playit-linux-amd64" ]; then
    echo "playit.gg agent already exists. Skipping download."
else
    echo "Downloading playit.gg agent..."
    wget -q https://github.com/playit-cloud/playit-agent/releases/latest/download/playit-linux-amd64
    chmod +x playit-linux-amd64
    echo "Download complete!"
fi

echo ""
echo "Starting playit.gg agent..."
echo "Follow the instructions to:"
echo "  1. Visit the URL shown"
echo "  2. Create/login to your playit.gg account"
echo "  3. Link your server"
echo "  4. Get your public Minecraft server address"
echo ""
echo "Press Ctrl+C to stop (but keep it running while server is active!)"
echo ""

./playit-linux-amd64

