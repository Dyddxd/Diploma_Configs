#!/bin/bash

echo "[SUSPICIOUS] Enumeration activity started"

cat /etc/passwd | head -n 5
id
sudo -l 2>/dev/null
ss -tulnp | head -n 10

echo "[SUSPICIOUS] Enumeration activity finished"