#!/bin/bash
echo "[TEST] Deep tree hierarchy test started"

# Корневой процесс (системный)
PARENT_PID=1000
echo "$PARENT_PID,0,root,,/sbin/init,root,0"

# Уровень 1: прямые потомки
for i in {1..5}; do
    PID=$((PARENT_PID + i * 100))
    echo "$PID,$PARENT_PID,child$i,,/usr/bin/system$i,root,0"
done

# Уровень 2: более глубокие ветки (каждый из У1 имеет ещё 2-3 потомков)
for i in {1..5}; do
    BASE_PID=$((PARENT_PID + i * 100))
    for j in {1..3}; do
        PID=$((BASE_PID + j * 10))
        echo "$PID,$BASE_PID,child$i-$j,,/usr/bin/app$i,root,0"
    done
done

# Уровень 3: самые глубокие процессы
for i in {1..3}; do
    BASE_PID=$((PARENT_PID + (i + 5) * 100))
    for j in {1..2}; do
        PID=$((BASE_PID + j * 5))
        echo "$PID,$BASE_PID,service$i-$j,,/usr/bin/deep$i,root,0"
    done
done

# Задержка между уровнями для разделения по времени (5 секунд)
sleep 5
echo "$PARENT_PID,0,helper,,/bin/bash,helper,0"

# Задержка между уровнями (3 секунды)
sleep 3

echo "[TEST] Deep tree hierarchy test finished - generated $(wc -l < /tmp/process_events.log) events"
