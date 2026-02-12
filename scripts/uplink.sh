#!/bin/bash
# UPLINK Helper Script
# Usage: ./uplink.sh "your prompt here"

set -e

PROMPT="$1"

if [ -z "$PROMPT" ]; then
    echo "❌ Error: No prompt provided"
    echo "Usage: ./uplink.sh 'your question here'"
    exit 1
fi

OUTPUT_FILE="/tmp/uplink_response_$(date +%s).md"

echo "📡 Sending to Gemini..."
gemini -p "I am the local OpenClaw executor. I need help with: $PROMPT" > "$OUTPUT_FILE"

sleep 2

echo "✅ Response received:"
echo "---"
cat "$OUTPUT_FILE"
echo "---"
echo "💾 Saved to: $OUTPUT_FILE"
