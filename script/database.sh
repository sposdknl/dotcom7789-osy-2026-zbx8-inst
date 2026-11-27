
#!/bin/bash
set -euo pipefail

DB_NAME="zabbix"
DB_USER="zabbix"
DB_PASS="ZabbixLab2026"

echo "Nastavuji MariaDB..."

systemctl enable --now mariadb

mariadb <<SQL
CREATE DATABASE IF NOT EXISTS ${DB_NAME}
CHARACTER SET utf8mb4
COLLATE utf8mb4_bin;

CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';

ALTER USER '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';

GRANT ALL PRIVILEGES ON ${DB_NAME}.*
TO '${DB_USER}'@'localhost';

FLUSH PRIVILEGES;
SQL

echo "Databaze Zabbix byla pripravena."
