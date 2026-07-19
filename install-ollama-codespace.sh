#!/bin/bash
# =====================================================
# Setup script for GitHub Codespaces + Ollama
# This runs automatically in Codespace or can be run manually
# =====================================================

set -e

echo "🚀 Setting up Ollama in GitHub Codespace..."

# Install Ollama if not present
if ! command -v ollama &> /dev/null; then
    echo "📦 Installing Ollama..."
    curl -fsSL https://ollama.com/install.sh | sh
fi

# Start Ollama server in background
echo "🖥️ Starting Ollama server..."
nohup ollama serve > /tmp/ollama.log 2>&1 &
sleep 4

echo "✅ Ollama is running!"

# Pre-load a good lightweight model
MODEL="qwen2.5:3b"

echo "📥 Pulling recommended model: $MODEL (this may take a few minutes)..."
ollama pull "$MODEL" || echo "Model pull may have failed, you can run manually later"

echo ""
echo "🎉 Setup complete!"
echo ""
echo "To chat inside Codespace terminal:"
echo "  ollama run $MODEL"
echo ""
echo "Ollama API available at: http://localhost:11434"
echo ""
echo "From Termux you will connect using 'gh codespace' commands (see README)"
