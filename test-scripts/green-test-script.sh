#!/bin/bash

echo "[SAFE] System info collection started"

uptime
df -h /
whoami
ps aux | head -n 5

echo "[SAFE] System info collection finished"