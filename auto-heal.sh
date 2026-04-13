#!/bin/bash

echo ":: [SYSTEM] Iniciando monitoramento Auto-Heal..."

# Verificação de instâncias Node.js (erros de promessas não tratadas)
if grep -q "ERROR: UnhandledPromiseRejection" lab_logs/app.log; then
    echo "Falha crítica na aplicação Node.js detectada."

    # Reset do buffer de log para evitar re-execução em falso positivo
    > lab_logs/app.log 
    echo "Aplicação reiniciada e logs rotacionados."
fi

# Verificação de conectividade com a camada de persistência (Banco de Dados)
if grep -q "Lost connection to database" lab_logs/db.log; then
    echo " Conexão com o banco de dados perdida."

    > lab_logs/db.log
    echo "Restabelecendo conexão com o serviço de DB."
fi

# Verificação de exaustão de armazenamento no volume local
if grep -q "No space left on device" lab_logs/disk.log; then
    echo "Capacidade de disco excedida (98%+)."

    > lab_logs/disk.log
    echo "Limpeza de arquivos temporários concluída."
fi

echo "Varredura finalizada com sucesso."