#!/bin/bash

# Minecraft Server Start Script
# Make sure server.jar is in this directory

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "Error: Java is not installed or not in PATH"
    echo "Please install Java 17 or higher"
    exit 1
fi

# Check if server.jar exists
if [ ! -f "server.jar" ]; then
    echo "Error: server.jar not found!"
    echo "Please download server.jar from https://www.minecraft.net/en-us/download/server"
    echo "and place it in this directory."
    exit 1
fi

# Check if EULA has been accepted
if [ ! -f "eula.txt" ] || ! grep -q "eula=true" eula.txt; then
    echo "Warning: EULA not accepted yet."
    echo "The server will start and create eula.txt."
    echo "Please edit eula.txt and change eula=false to eula=true"
    echo ""
    read -p "Press Enter to continue anyway..."
fi

# Memory settings (adjust as needed)
# -Xmx: Maximum memory
# -Xms: Initial memory
MEMORY="1024M"

# Start the server
echo "Starting Minecraft Server..."
echo "Memory allocated: ${MEMORY}"
echo "Press Ctrl+C to stop the server"
echo ""

java -Xmx${MEMORY} -Xms${MEMORY} -jar server.jar nogui

