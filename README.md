# AIO-Coding-Ollama Platforms

Unified local development environment for agentic AI across multiple platforms.

## Platforms
- **OpenCode**: Standalone agentic runner.
- **Hermes**: Local Ollama instance for the Hermes model.
- **Claude**: Cloud API proxy for Anthropic.
- **Codex**: Cloud API proxy for OpenAI.

## Quick Start

Use the interactive deployment script:
```bash
./deploy.sh
```

## Manual Deployment

Each platform is located in its own directory with a dedicated `README.md` and `docker-compose.yml`.

1. Navigate to a platform directory (e.g., `cd hermes`).
2. Follow the setup instructions in the local `README.md`.
3. Run `docker compose up -d`.

## Shared Infrastructure
All platforms communicate over a shared Docker network named `ai-network`. The `deploy.sh` script creates this automatically.
