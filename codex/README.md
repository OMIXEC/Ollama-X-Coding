# Codex CLI Environment (Aider)

This container provides a persistent environment with `aider-chat` installed. It is configured to act as your "Codex" agent, communicating directly with our central Ollama backend using OpenAI-compatible endpoints.

## Usage

1. Deploy via the root `deploy.sh` script.
2. Enter the interactive terminal to start coding:
   ```bash
   docker exec -it codex-cli bash
   aider
   ```
3. Your work will be saved in the `./workspace` directory on your host machine.
