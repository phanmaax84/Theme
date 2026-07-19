#!/bin/bash
# Runs every time the Codespace starts/restarts
echo "🖥️ Starting Ollama server..."

# Start Ollama in background if not running
if ! pgrep -x "ollama" > /dev/null; then
    nohup ollama serve > /tmp/ollama.log 2>&1 &
    sleep 4
fi

echo "✅ Ollama is running on port 11434"
echo "You can now connect from Termux using gh codespace commands."
