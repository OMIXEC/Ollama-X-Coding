#!/bin/bash
echo "Starting Ollama in the background..."
/bin/ollama serve &
pid=$!

echo "Waiting for Ollama to initialize..."
sleep 5

MODEL="nutboy02/Qwen3.6-35B-A3B-Claude-4.7-Opus-abliterated-uncenfull"
LOCAL_TAG="advanced-agent"

echo "Pulling the advanced model ($MODEL)... This may take a while."
ollama pull $MODEL

echo "Configuring the model for agentic context windows (32k)..."
cat << EOF > Modelfile
FROM $MODEL
PARAMETER num_ctx 32768
EOF

ollama create $LOCAL_TAG -f Modelfile
echo "Model '$LOCAL_TAG' is ready and serving!"

# Keep the container running by waiting on the Ollama process
wait $pid
