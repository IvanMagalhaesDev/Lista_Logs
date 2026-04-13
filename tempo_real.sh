#!/bin/bash

echo "Monitorando streams de log em tempo real (CTRL+C para encerrar)..."

# Pipe de monitoramento contínuo via tail para processamento de eventos
tail -F lab_logs/*.log | while read -r linha; do
  
  # Filtro seletivo para identificação de padrões críticos (case-insensitive)
  if echo "$linha" | grep -iqE "error|failed|warning"; then
    # Saída formatada com ANSI escape code para destaque visual de incidentes
    echo -e "\e[31m[CRITICAL EVENT]\e[0m $linha"
  fi
done