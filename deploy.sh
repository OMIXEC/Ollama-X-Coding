#!/bin/bash

# ASCII Art Header
echo "################################################################"
echo "#                                                              #"
echo "#   █████╗ ██╗ ██████╗       ██████╗ ██████╗ ██████╗  ██████╗  #"
echo "#  ██╔══██╗██║██╔═══██╗     ██╔════╝██╔═══██╗██╔══██╗██╔════╝  #"
echo "#  ███████║██║██║   ██║     ██║     ██║   ██║██║  ██║██║       #"
echo "#  ██╔══██║██║██║   ██║     ██║     ██║   ██║██║  ██║██║       #"
echo "#  ██║  ██║██║╚██████╔╝     ╚██████╗╚██████╔╝██████╔╝╚██████╗  #"
echo "#  ╚═╝  ╚═╝╚═╝ ╚═════╝       ╚═════╝ ╚═════╝ ╚═════╝  ╚═════╝  #"
echo "#                                                              #"
echo "#          --- AIO-Coding-Ollama Deployment ---                #"
echo "#                                                              #"
echo "################################################################"

# Ensure shared network exists
docker network inspect ai-network >/dev/null 2>&1 || \
    docker network create ai-network

show_menu() {
    echo ""
    echo "Select a platform to deploy:"
    echo "1. Deploy Ollama Backend (Auto-downloads Advanced Model)"
    echo "2. Deploy OpenCode CLI"
    echo "3. Deploy Claude CLI (claude-code + proxy)"
    echo "4. Deploy Codex CLI (aider)"
    echo "5. Deploy Hermes-Agent CLI"
    echo "6. Deploy OpenClaw CLI"
    echo "7. Deploy ALL"
    echo "8. Exit"
    echo ""
}

deploy_backend() {
    echo "Deploying Central Ollama Backend..."
    cd ollama-backend && docker compose up -d --build && cd ..
}

deploy_opencode() {
    echo "Deploying OpenCode CLI..."
    cd opencode && docker compose up -d --build && cd ..
}

deploy_claude() {
    echo "Deploying Claude CLI..."
    cd claude && docker compose up -d --build && cd ..
}

deploy_codex() {
    echo "Deploying Codex CLI..."
    cd codex && docker compose up -d --build && cd ..
}

deploy_hermes_agent() {
    echo "Deploying Hermes-Agent CLI..."
    cd hermes-agent && docker compose up -d --build && cd ..
}

deploy_openclaw() {
    echo "Deploying OpenClaw CLI..."
    cd openclaw && docker compose up -d --build && cd ..
}

while true; do
    show_menu
    read -p "Enter selection [1-8]: " choice
    case $choice in
        1) deploy_backend ;;
        2) deploy_opencode ;;
        3) deploy_claude ;;
        4) deploy_codex ;;
        5) deploy_hermes_agent ;;
        6) deploy_openclaw ;;
        7)
            deploy_backend
            # Give backend a moment to start before proxies
            sleep 3
            deploy_opencode
            deploy_claude
            deploy_codex
            deploy_hermes_agent
            deploy_openclaw
            ;;
        8) exit 0 ;;
        *) echo "Invalid selection." ;;
    esac
done
