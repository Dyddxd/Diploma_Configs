#!/bin/bash
echo "[TEST] Wide branching test started"

ROOT_PID=5000
echo "$ROOT_PID,0,root,,/usr/sbin/nginx,root,0"

# Генерируем 50 потомков для корня
for i in {1..50}; do
    PID=$((ROOT_PID + i))
    echo "$PID,$ROOT_PID,branch$i,,/usr/bin/branch$i,root,0"

    # Для первых 20 веток добавляем 2-3 дополнительных потомков
    if [ $i -le 20 ]; then
        for j in {1..3}; do
            CHILD_PID=$((PID + j))
            echo "$CHILD_PID,$PID,sub$i-$j,,/usr/bin/subbranch$i,root,0"
        done
    fi
done

# Задержка для создания временных разрывов в метках времени
sleep 2
echo "$ROOT_PID,0,cache,,/tmp/cache,warming,0"

echo "[TEST] Wide branching test finished - generated $(grep -c '' /tmp/process_events.log) processes"
