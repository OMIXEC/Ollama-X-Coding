# Central Ollama Backend

This service automatically downloads and configures the advanced model:
`nutboy02/Qwen3.6-35B-A3B-Claude-4.7-Opus-abliterated-uncenfull`

## Features
- **Auto-Download:** Pulls the model on first startup.
- **Context Expansion:** Generates a custom Modelfile to set `num_ctx 32768` to avoid agentic context limitations.
- **Tag:** Saves the customized model locally as `advanced-agent`.

## Usage
Deploy using the root `deploy.sh` script (Option 1).
