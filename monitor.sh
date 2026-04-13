#!/bin/bash

echo "Iniciando varredura de segurança e estabilidade..."
echo ""

# Escaneamento de integridade da stack de aplicação
if grep -q "ERROR" lab_logs/app.log; then
  echo "Anomalias detectadas no runtime da aplicação."
  
  # Extração de métricas de recorrência para análise de impacto
  ERROS_APP=$(grep -c "ERROR" lab_logs/app.log)
  echo "   [!] Ocorrências registradas: $ERROS_APP"
else
  echo "Status da aplicação: íntegro."
fi

echo ""

# Auditoria de eventos de autenticação e segurança de rede
if grep -q "Failed password" lab_logs/auth.log; then
  echo "Tentativas de acesso não autorizado identificadas."
  
  # Quantificação de vetores de força bruta (SSH)
  ATAQUES=$(grep -c "Failed password" lab_logs/auth.log)
  echo "   [!] Volume de tentativas bloqueadas: $ATAQUES"
else
  echo "Nenhum evento de intrusão detectado no serviço SSH."
fi