# Hermes-Agent Environment

This container provides a persistent environment with `hermes-agent` installed. It is configured to communicate directly with our central Ollama backend.

## Usage

1. Deploy via the root `deploy.sh` script.
2. Enter the interactive terminal to start interacting:
   ```bash
   docker exec -it hermes-agent-cli bash
   hermes
   ```
3. When prompted, ensure you configure it to use the OpenAI compatible endpoint matching the backend.
