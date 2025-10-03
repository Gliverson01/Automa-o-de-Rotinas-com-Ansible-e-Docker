#!/bin/bash

echo "--- Status do Sistema ---"
uptime

echo "\n--- Uso de Disco ---"
df -h

echo "\n--- Uso de Memória ---"
free -h

echo "\n--- Status dos Containers Docker ---"
docker ps -a

echo "\n--- Logs Recentes do Container Flask (últimas 10 linhas) ---"
docker logs flask-app --tail 10 2>/dev/null || echo "Container flask-app não encontrado ou sem logs."


