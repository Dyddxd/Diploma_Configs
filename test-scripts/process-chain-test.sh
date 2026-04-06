#!/bin/bash
echo "[TEST] Process chain test started"

# Корневой процесс (инициализация)
PARENT_PID=6000
echo "$PARENT_PID,0,root,,/bin/systemd,root,0"
sleep 1

# Первая цепочка: A -> B -> C
PID_B=$PARENT_PID
echo "$PID_B,$PARENT_PID,chain1,,/usr/bin/chain1,root,0"
sleep 2

PID_C=$((PARENT_PID + 100))
echo "$PID_C,$PID_B,chain2,,/usr/bin/chain2,root,0"
sleep 2

PID_D=$((PARENT_PID + 200))
echo "$PID_D,$PID_C,chain3,,/usr/bin/chain3,root,0"
sleep 2

# Вторая цепочка: D запускает E и F
sleep 1
PID_E=$((PARENT_PID + 300))
echo "$PID_E,$PID_D,chain_e,,/usr/bin/chain_e,root,0"
sleep 2

PID_F=$((PARENT_PID + 400))
echo "$PID_F,$PID_E,chain_f,,/usr/bin/chain_f,root,0"

# Объединение цепочек для визуализации
sleep 3
echo "$PID_E,$PID_D,merge,,/usr/bin/merge_chains,root,0"

echo "[TEST] Process chain test finished - generated $(grep -c 'chain' /tmp/process_events.log) process chains"
