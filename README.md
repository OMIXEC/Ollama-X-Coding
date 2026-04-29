# AIO-Coding-Ollama Platforms

Unified local development environment for agentic AI across multiple platforms, powered entirely by a central local Ollama model.

## The Model
This project automatically downloads and utilizes the advanced, context-expanded model:
`nutboy02/Qwen3.6-35B-A3B-Claude-4.7-Opus-abliterated-uncenfull`

## Platforms
- **Ollama Backend**: The central engine that runs the model and exposes the API.
- **OpenCode**: Runs `opencode` via node.
- **Claude**: Runs the official `@anthropic-ai/claude-code` CLI via a LiteLLM translator.
- **Codex**: Runs `aider-chat` (Python) acting as a Codex agent.
- **Hermes-Agent**: Runs `hermes-agent` (Python) for self-improving AI agent interactions.
- **OpenClaw**: Runs `openclaw` via node for multi-channel personal AI assistant integration.

## Quick Start

Use the interactive deployment script:
```bash
./deploy.sh
```
*Note: Always deploy the Ollama Backend first (Option 1) before deploying the CLI clients so the model is ready.*

## Workspace Integration
Each CLI platform (OpenCode, Claude, Codex, Hermes-Agent, OpenClaw) creates a `./workspace` directory on your host. You can place your code files in these workspaces, and the containers will have immediate access to them to start coding.

## How to Code
Once deployed, enter the respective CLI container:

**For OpenCode:**
```bash
docker exec -it opencode-cli sh
opencode run "your prompt" --model ollama-advanced/advanced-agent
```

**For Claude:**
```bash
docker exec -it claude-cli sh
claude
```

**For Codex (Aider):**
```bash
docker exec -it codex-cli bash
aider
```

**For Hermes-Agent:**
```bash
docker exec -it hermes-agent-cli bash
hermes
```

**For OpenClaw:**
```bash
docker exec -it openclaw-cli sh
openclaw
```
