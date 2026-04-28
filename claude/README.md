# Claude CLI Environment

This folder provides a complete local adaptation for Anthropic's official `claude-code` CLI. 

Because `claude-code` strictly expects Anthropic API responses, we run a **LiteLLM proxy** container (`claude-proxy`) alongside the **CLI container** (`claude-cli`). 
The proxy translates the Anthropic API calls into OpenAI format and forwards them to our central `ollama-backend`.

## Usage

1. Deploy via the root `deploy.sh` script.
2. Enter the interactive terminal to start coding:
   ```bash
   docker exec -it claude-cli sh
   claude
   ```
3. Your work will be saved in the `./workspace` directory on your host machine.
