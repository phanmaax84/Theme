#!/bin/bash
# ============================================
# Install and Run Ollama (Local Neural Network / LLM)
# Supports: Ubuntu/Debian Linux Server + Termux (Android)
# ============================================

set -e

echo "🚀 Ollama Installer Script"
echo "This script will install Ollama - a local GitHub-style neural network / LLM server."
echo ""

# Detect environment
if [ -n "$TERMUX_VERSION" ] || [ -d "/data/data/com.termux" ]; then
    ENV="termux"
    echo "📱 Detected: Termux (Android)"
else
    ENV="linux"
    echo "🖥️  Detected: Linux Server"
fi

echo ""

# Update system
echo "🔄 Updating system packages..."
if [ "$ENV" = "termux" ]; then
    pkg update -y && pkg upgrade -y
    pkg install -y curl wget git
else
    sudo apt update -y && sudo apt upgrade -y
    sudo apt install -y curl wget git
fi

echo "✅ System updated."

# Install Ollama
echo ""
echo "📦 Installing Ollama..."

if [ "$ENV" = "termux" ]; then
    # Termux specific install (Ollama available in pkg or via script)
    if command -v ollama &> /dev/null; then
        echo "Ollama already installed."
    else
        echo "Installing Ollama via Termux package..."
        pkg install -y ollama || {
            echo "Falling back to manual install..."
            curl -fsSL https://ollama.com/install.sh | sh
        }
    fi
else
    # Linux server
    curl -fsSL https://ollama.com/install.sh | sh
fi

echo "✅ Ollama installed."

# Create models directory
OLLAMA_MODELS_DIR="$HOME/.ollama/models"
mkdir -p "$OLLAMA_MODELS_DIR"

# Start Ollama server
echo ""
echo "🖥️ Starting Ollama server..."

if [ "$ENV" = "termux" ]; then
    # In Termux, run in background
    echo "Starting Ollama in background..."
    ollama serve > /dev/null 2>&1 &
    OLLAMA_PID=$!
    sleep 5
    echo "Ollama server started (PID: $OLLAMA_PID)"
    echo "Use 'termux-wake-lock' in another session to keep running when screen off."
else
    # Linux server: use systemd if possible
    if command -v systemctl &> /dev/null; then
        echo "Setting up systemd service for Ollama..."
        sudo tee /etc/systemd/system/ollama.service > /dev/null <<EOF
[Unit]
Description=Ollama Service
After=network-online.target

[Service]
ExecStart=/usr/local/bin/ollama serve
User=$USER
Restart=always
RestartSec=3
Environment="OLLAMA_HOST=0.0.0.0"
Environment="OLLAMA_MODELS=$OLLAMA_MODELS_DIR"

[Install]
WantedBy=default.target
EOF
        sudo systemctl daemon-reload
        sudo systemctl enable --now ollama
        echo "✅ Ollama service enabled and started."
        echo "Check status: sudo systemctl status ollama"
    else
        echo "Starting Ollama manually in background..."
        nohup ollama serve > /tmp/ollama.log 2>&1 &
        echo "Ollama started. Logs: tail -f /tmp/ollama.log"
    fi
fi

echo ""
echo "📥 Pulling a recommended lightweight model (good for servers/Termux)..."
echo "Recommended for most cases: qwen2.5:3b or gemma3:4b or llama3.2:3b"
echo ""

# Pull a small fast model by default
MODEL="qwen2.5:3b"

if [ "$ENV" = "termux" ]; then
    echo "⚠️  On Termux, start with small models like qwen2.5:1.5b or gemma3:2b for best performance."
    MODEL="qwen2.5:1.5b"
fi

echo "Downloading $MODEL (this may take time depending on your internet & device)..."
ollama pull "$MODEL" || echo "⚠️  Failed to pull $MODEL. You can pull later with: ollama pull $MODEL"

echo ""
echo "🎉 Installation complete!"
echo ""
echo "📋 Next steps:"
echo "  1. In a NEW terminal/session:"
if [ "$ENV" = "termux" ]; then
    echo "     - Run: termux-wake-lock   (keeps process alive)"
    echo "     - Then: ollama serve"
else
    echo "     - ollama serve   (or use the systemd service)"
fi
echo ""
echo "  2. To interact with the model (see instructions below):"
echo "     ollama run $MODEL"
echo ""
echo "  3. List models: ollama list"
echo "  4. Pull more models: ollama pull llama3.2:3b"
echo ""
echo "🌐 Ollama API will be available at http://localhost:11434"
echo ""
echo "To use from other devices on the network, set OLLAMA_HOST=0.0.0.0 before serve."
echo ""

if [ "$ENV" = "termux" ]; then
    echo "🔥 Termux tips:"
    echo "   - Keep this session open or use wake lock."
    echo "   - New session for chatting: ollama run <model>"
    echo "   - Models stored in ~/.ollama"
fi

echo "Script finished successfully."
