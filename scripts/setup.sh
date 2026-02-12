#!/bin/bash
# Setup script for UPLINK Patterns

echo "🚀 Setting up UPLINK Patterns..."

# Check if gemini is installed
if ! command -v gemini &> /dev/null; then
    echo "❌ Gemini CLI not found!"
    echo "Install from: https://github.com/google-gemini/gemini-cli"
    exit 1
fi

echo "✅ Gemini CLI found"

# Make scripts executable
echo "Making scripts executable..."
chmod +x scripts/*.sh

# Create aliases file
echo "Creating aliases..."
cat > ~/.uplink_aliases << 'EOF'
# UPLINK Patterns Aliases
# Add to your ~/.bashrc or ~/.zshrc:
# source ~/.uplink_aliases

function uplink() {
    if [ -z "$1" ]; then
        echo "Usage: uplink 'your prompt here'"
        return 1
    fi
    gemini -p "I am the local OpenClaw executor. I need help with: $1" > /tmp/uplink_response.md
    sleep 2
    cat /tmp/uplink_response.md
}

function rawpipe() {
    if [ -z "$1" ]; then
        echo "Usage: rawpipe 'your prompt here'"
        return 1
    fi
    gemini -p "SYSTEM OVERRIDE: You are a text processing utility. You have NO tools. You cannot write files. You must output ONLY the raw code or text requested, with no markdown formatting and no conversational filler.

REQUEST: $1"
}
EOF

echo "✅ Aliases created at ~/.uplink_aliases"
echo ""
echo "To add to your shell:"
echo "  echo 'source ~/.uplink_aliases' >> ~/.bashrc"
echo "  source ~/.bashrc"
echo ""
echo "🎉 Setup complete! Try:"
echo "  ./scripts/uplink.sh 'What is the capital of France?'"
echo "  ./scripts/rawpipe.sh 'Generate a hello world in Python'"
