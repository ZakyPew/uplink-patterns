# Troubleshooting

Common issues and solutions.

## Gemini CLI Not Found

**Error:** `gemini: command not found`

**Fix:**
```bash
# Install Gemini CLI
npm install -g @google/gemini-cli

# Or follow: https://github.com/google-gemini/gemini-cli
```

---

## No Response from UPLINK

**Error:** File is empty or command hangs

**Fix:**
```bash
# Check Gemini is working
gemini -p "Hello"

# Increase sleep time
sleep 5  # instead of sleep 2

# Check output file exists
ls -la /tmp/uplink_response_*.md
```

---

## Raw Pipe Has Markdown

**Error:** Output still has ```python or other markdown

**Fix:**
- The SYSTEM OVERRIDE isn't 100% perfect
- You may need to strip markdown manually:
```bash
sed 's/```python//g; s/```//g' output.py > clean.py
```

Or regenerate with stricter prompt:
```bash
gemini -p "RAW TEXT ONLY. NO MARKDOWN. NO CODE BLOCKS. 
JUST PLAIN PYTHON CODE. ..."
```

---

## Permission Denied on Scripts

**Error:** `Permission denied`

**Fix:**
```bash
chmod +x scripts/*.sh
```

---

## Token Count Not Reduced

**Issue:** Still using lots of tokens

**Common causes:**
1. Not actually offloading (still reasoning in main session)
2. Reading entire response into context
3. Iterating too many times in main session

**Fix:**
- Use scripts directly (don't copy/paste into main session)
- Process responses in chunks
- Use UPLINK again for iterations, don't extend main session

---

## Output Truncated

**Error:** Gemini response is cut off

**Fix:**
```bash
# For long outputs, request multiple files
./rawpipe.sh "Generate part 1: imports and setup" > part1.py
./rawpipe.sh "Generate part 2: main functions" > part2.py
./rawpipe.sh "Generate part 3: CLI interface" > part3.py

# Then combine
cat part1.py part2.py part3.py > main.py
```

---

## Rate Limits

**Error:** Too many requests

**Fix:**
- Add delays between requests: `sleep 5`
- Batch requests when possible
- Use Gemini Pro for higher limits

---

## Still Having Issues?

1. Check [GitHub Issues](../../issues)
2. Join the OpenClaw Discord
3. Message @ZakyPews on Twitter

---

## Debug Mode

Enable debug output:

```bash
export UPLINK_DEBUG=1
./uplink.sh "test"
```
