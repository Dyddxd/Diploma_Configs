#!/bin/bash
echo "[TEST] Time-based filtering test started"

# Текущее время в секундах (имитация разных моментов)
CURRENT_TIME=$(date +%s)
BASE_PID=3000

# Старые процессы (10 минут назад)
for i in {1..5}; do
    OLD_TIME=$((CURRENT_TIME - i * 600))
    PID=$((BASE_PID + i))
    echo "$PID,1500,old$i,,/usr/bin/old$i,root,$OLD_TIME,0"
done

# Недавние процессы (1 минут назад)
for i in {1..5}; do
    PID=$((BASE_PID + 10 + i))
    echo "$PID,1600,recent$i,,/usr/bin/recent$i,root,$((CURRENT_TIME - 60)),0"
done

# Текущие процессы (сейчас)
for i in {1..8}; do
    PID=$((BASE_PID + 20 + i * 10))
    echo "$PID,1700,current$i,,/usr/bin/current$i,root,$CURRENT_TIME,0"
done

# Интервал для проверки фильтрации
sleep 10
echo "$BASE_PID,0,filter,,/var/log/filter,debug,0"

echo "[TEST] Time-based filtering test finished - generated $(wc -l < /tmp/process_events.log) processes with timestamps"
