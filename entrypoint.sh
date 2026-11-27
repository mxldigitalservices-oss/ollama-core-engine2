#!/bin/sh
set -e

ollama serve &
PID=$!

echo "Esperando a que Ollama arranque..."
until ollama list >/dev/null 2>&1; do
  sleep 1
done

MODELO="${OLLAMA_MODEL:-qwen2.5:0.5b}"
echo "Verificando modelo liviano de texto: $MODELO"
ollama pull "$MODELO"

wait $PID
