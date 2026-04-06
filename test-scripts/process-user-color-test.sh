#!/bin/bash

LOG_FILE="/tmp/process_events.log"

# Очищаем файл перед началом теста
> "$LOG_FILE"

echo "[TEST] User-based color coding test started"

USERS=(root daemon www-data nginx postgres unknown_user)

for user_idx in "${!USERS[@]}"; do
    USER="${USERS[$user_idx]}"
    # Исправлена арифметика: использование $(( ))
    BASE_PID=$((2000 + (user_idx * 100)))

    # Корневой процесс пользователя
    case $USER in
        root)          CMD="/usr/sbin/init" ;;
        daemon)       CMD="/usr/sbin/daemon" ;;
        www-data)     CMD="/usr/sbin/nginx" ;;
        nginx)        CMD="/usr/sbin/nginx-worker" ;;
        postgres)      CMD="/usr/bin/postgres" ;;
        unknown_user)  CMD="/bin/unknown_proc" ;;
    esac
    
    # Добавлено перенаправление в файл
    echo "$BASE_PID,0,$USER,,${CMD},root,0" >> "$LOG_FILE"

    # Пользовательские процессы (5-10 на пользователя)
    for i in {1..8}; do
        PID=$((BASE_PID + i))
        echo "$PID,$BASE_PID,$USER-worker$i,,${CMD}-worker,root,0" >> "$LOG_FILE"
    done
done

# Задержка для проверки фильтрации по пользователям
sleep 1

# Добавлено перенаправление в файл
echo "$BASE_PID,0,auth,,/dev/null,0" >> "$LOG_FILE"

# Подсчет строк в файле
COUNT=$(grep -c '' "$LOG_FILE" 2>/dev/null || echo 0)

echo "[TEST] User-based color coding test finished - generated $COUNT user processes"