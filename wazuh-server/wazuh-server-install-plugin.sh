#!/bin/bash

set -e  # Прервать выполнение при ошибке любой команды

# Переход в директорию OpenSearch Dashboards
cd /usr/share/opensearch-dashboards || { echo "Не удалось перейти в /usr/share/opensearch-dashboards"; exit 1; }

# Копирование ZIP-файла плагина во временный каталог
cp /home/nikita/processTreeViewer-3.4.0.zip /tmp/ || { echo "Не удалось скопировать файл плагина в /tmp/"; exit 1; }

# Установка плагина от имени пользователя opensearch-dashboards
sudo -u opensearch-dashboards ./bin/opensearch-dashboards-plugin install file:///tmp/processTreeViewer-3.4.0.zip

# Перезапуск службы OpenSearch Dashboards
sudo systemctl restart opensearch-dashboards.service

# Показ статуса службы (для информации — не прерывает скрипт при ошибке)
echo "Статус службы opensearch-dashboards:"
sudo systemctl status opensearch-dashboards.service --no-pager