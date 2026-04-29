# OpenClaw Environment

This container provides a persistent environment with `openclaw` installed globally. It points to our central Ollama backend to handle inference.

## Usage

1. Deploy via the root `deploy.sh` script.
2. Enter the interactive terminal to start interacting:
   ```bash
   docker exec -it openclaw-cli sh
   openclaw
   ```
