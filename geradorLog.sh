#!/bin/bash

LOG_DIR="./lab_logs"
SYSLOG="$LOG_DIR/syslog.log"
AUTHLOG="$LOG_DIR/auth.log"
APPLOG="$LOG_DIR/app.log"
DBLOG="$LOG_DIR/db.log"
DISKLOG="$LOG_DIR/disk.log"

mkdir -p $LOG_DIR

# Limpar logs
> $SYSLOG
> $AUTHLOG
> $APPLOG
> $DBLOG
> $DISKLOG

echo "🚀 Iniciando laboratório de logs em tempo real..."
echo "Pressione CTRL+C para parar"

agora() {
  date "+%b %d %H:%M:%S"
}

while true
do
  echo "$(agora) server systemd[1]: Running routine check..." >> $SYSLOG

  # =============================
  # EVENTO ALEATÓRIO
  # =============================
  evento=$((RANDOM % 5))

  case $evento in

    # =============================
    # 0 - SISTEMA NORMAL
    # =============================
    0)
      echo "$(agora) server systemd[1]: System running normally." >> $SYSLOG
      ;;

    # =============================
    # 1 - API NODE QUEBRANDO
    # =============================
    1)
      echo "$(agora) server node[3001]: ERROR: UnhandledPromiseRejectionWarning" >> $APPLOG
      echo "$(agora) server node[3001]: ERROR: Cannot read property 'data' of undefined" >> $APPLOG
      echo "$(agora) server systemd[1]: node.service: Failed." >> $SYSLOG
      ;;

    # =============================
    # 2 - BANCO DE DADOS CAINDO
    # =============================
    2)
      echo "$(agora) server mysql[2200]: ERROR: Lost connection to database" >> $DBLOG
      echo "$(agora) server mysql[2200]: ERROR 2002 (HY000): Can't connect to MySQL server" >> $DBLOG
      echo "$(agora) server systemd[1]: mysql.service: Failed." >> $SYSLOG
      ;;

    # =============================
    # 3 - DISCO CHEIO
    # =============================
    3)
      echo "$(agora) server kernel: WARNING: Disk usage at 98%" >> $DISKLOG
      echo "$(agora) server kernel: ERROR: No space left on device" >> $DISKLOG
      echo "$(agora) server systemd[1]: Failed to write logs due to disk full." >> $SYSLOG
      ;;

    # =============================
    # 4 - ATAQUE SSH
    # =============================
    4)
      echo "$(agora) server sshd[2222]: Failed password for invalid user root from 192.168.1.$((RANDOM % 255)) port 22 ssh2" >> $AUTHLOG
      ;;

  esac

  sleep 2
done

tail -f lab_logs/syslog.log

tail -f lab_logs/*.log
