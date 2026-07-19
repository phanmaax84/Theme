#!/bin/bash
# Start Ollama server in background (runs every time Codespace starts)

echo "🖥️ Starting Ollama server on GitHub Codespace..."

# Kill any existing ollama process
pkill ollama 2>/dev/null || true

# Start in background
nohup ollama serve > /tmp/ollama.log 2>&1 &
sleep 3

# Check status
if pgrep -x "ollama" > /dev/null; then
    echo "✅ Ollama server is running!"
    echo "API available at http://localhost:11434"
else
    echo "⚠️ Ollama server failed to start. Check /tmp/ollama.log"
    cat /tmp/ollama.log || true
fi
