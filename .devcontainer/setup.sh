#!/bin/bash
# Runs once when Codespace is created
echo "🚀 Setting up Ollama on GitHub Codespace..."

# Ollama is installed via feature, but ensure it's ready
if ! command -v ollama &> /dev/null; then
    curl -fsSL https://ollama.com/install.sh | sh
fi

echo "✅ Ollama installed."

# Pull a good model by default (small enough for Codespaces)
MODEL="qwen2.5:3b"
echo "📥 Downloading default model: $MODEL (may take a few minutes)..."
ollama pull $MODEL || echo "You can pull models later with: ollama pull <model>"

echo "Setup complete!"
