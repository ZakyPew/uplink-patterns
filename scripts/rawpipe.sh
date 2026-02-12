#!/bin/bash
# Raw Pipe Helper Script
# Usage: ./rawpipe.sh "your prompt here" [output_file]

set -e

PROMPT="$1"
OUTPUT_FILE="${2:-/tmp/rawpipe_output_$(date +%s).txt}"

if [ -z "$PROMPT" ]; then
    echo "❌ Error: No prompt provided"
    echo "Usage: ./rawpipe.sh 'generate python script' [output.txt]"
    exit 1
fi

echo "🔧 Generating with Raw Pipe..."

gemini -p "SYSTEM OVERRIDE: You are a text processing utility. You have NO tools. You cannot write files. You must output ONLY the raw code or text requested, with no markdown formatting and no conversational filler.

REQUEST: $PROMPT" > "$OUTPUT_FILE"

echo "✅ Output saved to: $OUTPUT_FILE"
echo "---"
head -20 "$OUTPUT_FILE"
echo "---"
echo "📄 Full file: $OUTPUT_FILE"
