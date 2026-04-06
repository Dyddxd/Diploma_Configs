#!/bin/bash

set -e  # Завершить выполнение при первой ошибке

# Переход в директорию OpenSearch Dashboards
cd /usr/share/opensearch-dashboards || { echo "Ошибка: не удалось перейти в /usr/share/opensearch-dashboards"; exit 1; }

# Удаление директории плагина
sudo rm -rf plugins/processTreeViewer/ || { echo "Предупреждение: не удалось удалить plugins/processTreeViewer/ (возможно, её не существует)"; }

# Вывод списка установленных плагинов
echo "Список установленных плагинов:"
./bin/opensearch-dashboards-plugin list

# Перезапуск службы OpenSearch Dashboards
echo "Перезапуск службы opensearch-dashboards..."
sudo systemctl restart opensearch-dashboards.service

# Показ статуса службы
echo "Текущий статус службы opensearch-dashboards:"
sudo systemctl status opensearch-dashboards.service --no-pager