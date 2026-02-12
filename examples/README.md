# Examples

Real-world usage examples for UPLINK Patterns.

## Example 1: Web App Development

See `webapp/` directory for a complete FastAPI + React todo app.

### Using UPLINK for Architecture

```bash
# Get architecture advice
./uplink.sh "Design a FastAPI + React todo app with user auth, 
database models, and REST API endpoints. Include folder structure."

# Read the response and implement
```

### Using Raw Pipe for Code

```bash
# Generate backend
cd webapp
../rawpipe.sh "Generate FastAPI main.py with User and Todo models, 
SQLite database, JWT auth, and CRUD endpoints" > backend/main.py

# Generate frontend
../rawpipe.sh "Generate React App.jsx with login form, todo list, 
and API integration using axios" > frontend/src/App.jsx
```

### Local Execution

```bash
# Install deps
pip install -r backend/requirements.txt
cd frontend && npm install

# Run
python backend/main.py &
npm start
```

**Tokens used:** ~8k vs ~60k+ without patterns

---

## Example 2: Data Analysis Pipeline

```bash
# Research data processing approach
./uplink.sh "What's the best way to process 10GB CSV files in Python? 
Compare pandas, polars, and dask."

# Generate processing script
./rawpipe.sh "Generate Python script using polars to:
1. Read large CSV in chunks
2. Filter rows where value > 100
3. Group by category and sum
4. Output to parquet" > process_data.py

# Execute
python process_data.py
```

**Tokens used:** ~4k vs ~25k without patterns

---

## Example 3: Documentation Generator

```bash
# Research documentation best practices
./uplink.sh "What are the best practices for Python API documentation? 
Compare Sphinx, MkDocs, and pdoc."

# Generate documentation
./rawpipe.sh "Generate comprehensive README.md for a Python CLI tool 
that converts images to WebP format. Include installation, usage, 
and examples." > README.md
```

**Tokens used:** ~3k vs ~18k without patterns

---

## Example 4: Complex Problem Solving

```bash
# Research solution approaches
./uplink.sh "I need to implement real-time collaboration in a web app. 
Compare WebSockets, Server-Sent Events, and WebRTC for this use case."

# Get implementation plan
./uplink.sh "Given WebSockets is best, provide a detailed implementation 
plan for a collaborative text editor with operational transforms."

# Generate code components
./rawpipe.sh "Generate Node.js WebSocket server with room management 
and message broadcasting" > server.js

./rawpipe.sh "Generate React component for collaborative editor using 
Socket.io client with cursor tracking" > Editor.jsx
```

**Tokens used:** ~10k vs ~70k without patterns

---

## Tips for Each Example

1. **Always review** generated code before execution
2. **Test incrementally** - don't generate everything at once
3. **Cache responses** - save UPLINK outputs for reference
4. **Iterate** - use UPLINK again if the first response isn't quite right

---

See individual directories for complete code.
