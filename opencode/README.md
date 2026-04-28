# OpenCode CLI Environment

This container provides a persistent environment with `opencode` installed globally, configured to communicate seamlessly with our central Ollama backend.

## Usage

1. Deploy via the root `deploy.sh` script.
2. Enter the interactive terminal to start coding:
   ```bash
   docker exec -it opencode-cli sh
   opencode run "your prompt" --model ollama-advanced/advanced-agent
   ```
3. Your work will be saved in the `./workspace` directory on your host machine.
