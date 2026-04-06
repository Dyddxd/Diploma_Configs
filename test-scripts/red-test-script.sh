#!/bin/bash

echo "[DANGEROUS] Simulated attack-like activity started"

# Попытка доступа к защищённым файлам (без успеха)
cat /etc/shadow 2>/dev/null

# Попытка выполнения shell из /tmp
echo "echo test" > /tmp/fake.sh
chmod +x /tmp/fake.sh
/tmp/fake.sh

# Попытка sudo (без пароля)
sudo cat /etc/shadow 2>/dev/null

rm -f /tmp/fake.sh

echo "[DANGEROUS] Simulated attack-like activity finished"