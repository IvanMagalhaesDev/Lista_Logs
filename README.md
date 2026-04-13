# Laboratório Prático: Monitoramento e Análise de Logs
**Aluno:** Ivan Magalhães
**Professor:** Dr. Renato William Rodrigues de Souza
**Instituição:** IFCE Campus Boa Viagem
**Disciplina:** DevOps

---

## Nível 1: Observação

**Comandos de exploração inicial:**
*  **Listar arquivos gerados:** `ls -lh lab_logs/` 
*  **Acompanhar logs em tempo real:** `tail -f lab_logs/*.log` 

**Papel dos serviços:**
*  **systemd:** Gerenciador central de serviços e inicialização do sistema. 
*  **node:** Ambiente de execução da aplicação Node.js. 
*  **mysql:** Sistema de gerenciamento de banco de dados.
*  **sshd:** Serviço de conexões remotas seguras via SSH. 

## Nível 2: Análise

*  **Erros da aplicação:** Identificação de falhas através do comando `grep "ERROR" lab_logs/app.log`. 
*  **Falhas no banco:** Identificação de problemas de conexão ou execução no banco de dados. 
*  **Ataques SSH:** Detecção de tentativas de invasão via `grep "Failed password" lab_logs/auth.log`. 
*  **Problemas de disco:** Verificação de falta de espaço através de `grep "No space left" lab_logs/disk.log`. 

---

## Nível 3: Correlação

*  **(a) Aplicação vs. Sistema:** Relaciona-se o comportamento da aplicação com os eventos registrados pelo sistema operacional para diagnóstico de causa raiz. 
*  **(b) Padrão de falhas:** Observação de recorrências e dependências entre diferentes serviços (ex: banco indisponível afetando a aplicação). 
*  **(c) Maior frequência:** Análise para determinar qual tipo de erro ocorre com maior volume no ambiente. 

---

## Nível 4: Automação

Desenvolvimento de scripts Shell para otimização do monitoramento:
*  **Detecção de Erros e Ataques:** Scripts que automatizam a varredura de `app.log` e `auth.log` para alertas imediatos.
*  **Monitoramento em Tempo Real:** Implementação de ferramenta que consolida múltiplos logs em uma única saída de terminal.

---

## Nível 5: Resposta a Incidentes

**(a) Ações de mitigação indicadas:**
*  **Falha na aplicação:** Reinicialização e análise de código. 
*  **Falha no banco de dados:** Verificação de integridade e restart do serviço MySQL. 
*  **Disco cheio:** Limpeza de arquivos temporários e expansão de volume. 
*  **Ataque SSH:** Bloqueio de IPs e reforço de políticas de autenticação. 

 **(b) Identificação de IPs suspeitos:** Uso de ferramentas de texto para filtrar e listar os endereços de origem de tentativas de acesso negadas. 

---

## 🚀 Desafio Final: Sistema Auto-Heal

Foi desenvolvido o script `auto-heal.sh` que automatiza o ciclo de detecção e resposta.  O sistema monitora ativamente falhas na aplicação, banco de dados e disco, exibindo alertas visuais e executando rotinas automáticas de recuperação.

---

## 6. Questões para Discussão

*  **Qual tipo de falha é mais crítica?** Análise sobre o impacto de cada falha na continuidade do negócio. 
*  **Logs ajudam na prevenção de problemas?** Discussão sobre o uso de dados históricos para antecipar falhas. 
*  **Como automatizar respostas a incidentes?** Estratégias para escalar a automação além de scripts básicos. 