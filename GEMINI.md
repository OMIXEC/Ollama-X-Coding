# Project Gemini - Ollama Agentic Setup

Project for configure local AI agents (Claude, Codex, opencode, etc.) using Ollama as backend provider. Focus on enable agentic tool use by bypass default Ollama context window limits.

## Project Overview

- **Core Tech:** Docker, Ollama, GPU (NVIDIA).
- **Integrations:** `opencode` (agentic tool execution).
- **Key Insight:** Default Ollama context (4096) often block tools. Fix → manual model parameter `num_ctx` adjustment + custom model save.

## Building and Running

### Prerequisites
- Docker + NVIDIA Container Toolkit.
- `.env` file with `OLLAMA_DATA` and `DOCKER_NETWORK` defined.

### Commands
- **Start Services:**
  ```bash
  docker compose up -d
  ```
- **Pull & Configure Model (Example: qwen3:8b):**
  ```bash
  # Pull
  docker compose exec ollama ollama pull qwen3:8b
  
  # Configure Context (Agentic Fix)
  docker compose exec ollama bash
  ollama run qwen3:8b
  >>> /set parameter num_ctx 16384
  >>> /save qwen3:8b-16k
  >>> /bye
  ```

## Configuration

### `opencode` Integration
Use `~/.config/opencode/config.json`:
```json
{
  "provider": {
    "ollama": {
      "npm": "@ai-sdk/openai-compatible",
      "options": { "baseURL": "http://localhost:11434/v1" },
      "models": {
        "qwen3:8b-16k": { "tools": true }
      }
    }
  }
}
```

## Key Files
- `docker-compose.yml`: Ollama service with GPU passthrough and volume persistence.
- `README.md`: Detailed walkthrough for context window fix and tool verification.
