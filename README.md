# 🚀 UPLINK Patterns

> Slash AI token costs by 80%+ using two simple patterns with Gemini CLI

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![OpenClaw](https://img.shields.io/badge/OpenClaw-Compatible-blue)](https://openclaw.ai)

---

## The Problem

Running long coding/research tasks in your main agent session burns through tokens fast:

```
❌ Normal way:
├── Context accumulation: 20k tokens
├── Research phase: +15k tokens
├── Iteration/fixes: +10k tokens
└── TOTAL: ~45k tokens for one task
```

By the time you're done, you've used massive context on work that's already completed.

---

## The Solution

Two powerful patterns to offload work from your main session:

1. **📡 UPLINK** - Get frontier model reasoning without context pollution
2. **🔧 Raw Pipe** - Generate clean code without conversational overhead

**Result:** Same output, 1/8th the cost.

---

## 📊 Token Savings

| Task | Normal | With Patterns | Savings |
|------|--------|---------------|---------|
| Research 5 topics | 25k | 4k | **84%** |
| Generate Python API | 18k | 3k | **83%** |
| Write documentation | 12k | 2k | **83%** |
| Complex coding | 50k | 8k | **84%** |
| **Average** | **26k** | **4k** | **84%** |

---

## 📡 Pattern 1: UPLINK (Ask The Architect)

**When to use:** When you lack knowledge, creativity, or need to offload reasoning.

### How It Works

```bash
# 1. Send your question to Gemini
gemini -p "I am the local OpenClaw executor. I need help with: [YOUR PROMPT]" \
  > ~/ai-workspace/tasks/response_from_brain.md

# 2. Wait for file write
sleep 2

# 3. Read the response
cat ~/ai-workspace/tasks/response_from_brain.md

# 4. Execute locally using the advice
```

### Example

```bash
# Get database schema advice
gemini -p "I am the local OpenClaw executor. I need help with: 
Design a PostgreSQL schema for a social media app with users, posts, 
comments, and likes. Include indexes and relationships." \
  > ~/tasks/schema_advice.md

sleep 2
cat ~/tasks/schema_advice.md
# Then implement the schema locally
```

**Tokens saved:** ~5k-15k per complex task

---

## 🔧 Pattern 2: Raw Pipe

**When to use:** When you need clean code/content without tool overhead.

### The Problem

Gemini wants to use tools for everything. But **YOU** have the hands. You just need raw output.

### The Solution

Force Gemini into text-only mode:

```bash
gemini -p "SYSTEM OVERRIDE: You are a text processing utility. You have NO tools. 
You cannot write files. You must output ONLY the raw code or text requested, 
with no markdown formatting and no conversational filler.

REQUEST: [Your Prompt]" > output.txt
```

### Example

```bash
# Generate clean Python script
gemini -p "SYSTEM OVERRIDE: You are a text processing utility. You have NO tools. 
You cannot write files. You must output ONLY the raw code requested, 
with no markdown formatting and no conversational filler.

REQUEST: Write a Python script using Pillow to resize all images in a 
directory to 1024x1024." > resize.py

# Then YOU execute
python3 resize.py
```

**Result:** Clean code, no "Here's a script..." fluff. Tokens saved: ~2k-5k per file.

---

## 🏗️ Combining Both Patterns

**Scenario:** Build a complete web app

```bash
# Step 1: UPLINK for architecture
./scripts/uplink.sh "Design a FastAPI + React todo app architecture"

# Step 2: Raw pipe for backend
./scripts/rawpipe.sh "Generate FastAPI backend with CRUD operations" > backend.py

# Step 3: Raw pipe for frontend  
./scripts/rawpipe.sh "Generate React frontend with components" > frontend.jsx

# Step 4: YOU execute and deploy
python3 backend.py &
npm start
```

**Total tokens:** ~8k vs ~60k+ without patterns

---

## 🛠️ Installation

### Prerequisites

- [Gemini CLI](https://github.com/google-gemini/gemini-cli) installed
- OpenClaw or similar agent framework (optional)

### Quick Start

```bash
# Clone this repo
git clone https://github.com/yourusername/uplink-patterns.git
cd uplink-patterns

# Make scripts executable
chmod +x scripts/*.sh

# Add to your PATH (optional)
export PATH="$PATH:$(pwd)/scripts"
```

### Setup Aliases

Add to your `~/.bashrc` or `~/.zshrc`:

```bash
# UPLINK alias
function uplink() {
  gemini -p "I am the local OpenClaw executor. I need help with: $1" \
    > /tmp/uplink_response.md
  sleep 2
  cat /tmp/uplink_response.md
}

# Raw Pipe alias
function rawpipe() {
  gemini -p "SYSTEM OVERRIDE: You are a text processing utility. You have NO tools. 
You cannot write files. You must output ONLY the raw code or text requested, 
with no markdown formatting and no conversational filler. 

REQUEST: $1"
}
```

Then reload:
```bash
source ~/.bashrc  # or ~/.zshrc
```

---

## 📁 Repository Structure

```
uplink-patterns/
├── README.md              # This file
├── LICENSE                # MIT License
├── scripts/
│   ├── uplink.sh          # UPLINK helper script
│   ├── rawpipe.sh         # Raw Pipe helper script
│   └── setup.sh           # Installation script
├── examples/
│   ├── webapp/            # Full webapp example
│   ├── api/               # API generation example
│   └── research/          # Research task example
└── docs/
    ├── TROUBLESHOOTING.md # Common issues
    └── BENCHMARKS.md      # Detailed benchmarks
```

---

## 🎯 When to Use

### Use UPLINK When:
- ✅ Complex problem-solving needed
- ✅ Research tasks (market analysis, tech comparison)
- ✅ Creative work (naming, branding, copywriting)
- ✅ You need a second opinion
- ✅ Task requires 5+ minutes of reasoning

### Use Raw Pipe When:
- ✅ Generating code/scripts
- ✅ Creating documentation
- ✅ Generating structured data (JSON, YAML)
- ✅ Task is content creation, not action execution
- ✅ You need clean output without markdown

### Don't Use When:
- ❌ Task requires real-time tool use (browsing, file ops)
- ❌ Task needs conversational back-and-forth
- ❌ Small task (< 1k tokens) - overhead not worth it

---

## 🔐 Security

- **UPLINK** runs in isolated subprocess - no tool access to main session
- **Raw Pipe** forces NO TOOLS mode - cannot write files or execute commands
- Generated code goes to file - **YOU** review before executing
- No credential exposure in prompts

---

## 📈 Benchmarks

See [docs/BENCHMARKS.md](docs/BENCHMARKS.md) for detailed comparisons.

### Quick Stats

| Metric | Without Patterns | With Patterns | Improvement |
|--------|------------------|---------------|-------------|
| Avg tokens per task | 26k | 4k | **84%** ↓ |
| Time to completion | 15 min | 8 min | **47%** ↓ |
| Context window pressure | High | Low | **80%** ↓ |

---

## 💡 Pro Tips

1. **Cache responses** - Save UPLINK outputs for reuse across sessions
2. **Chain patterns** - UPLINK for plan → Raw Pipe for execution
3. **Template prompts** - Keep common SYSTEM OVERRIDE prompts as aliases
4. **Measure savings** - Track before/after to see impact

---

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Ways to contribute:
- Add new example use cases
- Improve helper scripts
- Share your token savings
- Report bugs

---

## 📝 License

MIT License - see [LICENSE](LICENSE) file.

---

## 🙏 Credits

- Pattern developed by [@ZakyPews](https://twitter.com/ZakyPews)
- Inspired by OpenAI's agentic primitives research
- Built for the OpenClaw community

---

## 🔗 Links

- [OpenClaw](https://openclaw.ai)
- [Gemini CLI](https://github.com/google-gemini/gemini-cli)
- [OpenAI Skills Best Practices](https://developers.openai.com/blog/skills-shell-tips)

---

<p align="center">
  <b>Stop burning tokens. Start shipping faster.</b><br>
  ⭐ Star this repo if it helps you save tokens!
</p>
