#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

DB_NAME="zabbix"
DB_USER="zabbix"
DB_PASS="ZabbixLab2026"

echo "======================================"
echo " INSTALACE ZABBIX SERVER 8.0 LTS"
echo "======================================"

# Pridani oficialniho repozitare Zabbix 8.0
echo "[1/6] Pridavam Zabbix repository..."

cd /tmp

if ! dpkg -s zabbix-release >/dev/null 2>&1; then
    wget -q https://repo.zabbix.com/zabbix/8.0/release/debian/pool/main/z/zabbix-release/zabbix-release_latest+debian13_all.deb
    dpkg -i zabbix-release_latest+debian13_all.deb
fi

apt-get update

# Instalace Zabbix balicku
echo "[2/6] Instaluji Zabbix..."

apt-get install -y \
    zabbix-server-mysql \
    zabbix-frontend-php \
    zabbix-apache-conf \
    zabbix-sql-scripts \
    zabbix-agent

# Kontrola databaze
echo "[3/6] Kontroluji databazi..."

if ! mariadb -N -e "SHOW DATABASES LIKE '${DB_NAME}';" | grep -qx "${DB_NAME}"; then
    echo "Databaze neexistuje!"
    exit 1
fi

# Nastaveni pristupu do databaze
echo "[4/6] Kontroluji databazoveho uzivatele..."

mariadb <<SQL
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';

ALTER USER '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';

GRANT ALL PRIVILEGES ON ${DB_NAME}.*
TO '${DB_USER}'@'localhost';

FLUSH PRIVILEGES;
SQL

# Kontrola tabulek a import schematu
echo "[5/6] Kontroluji databazove schema..."

TABLE_COUNT=$(mariadb -N -e \
"SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${DB_NAME}';")

if [ "$TABLE_COUNT" -eq 0 ]; then

    echo "Importuji databazove schema..."

    zcat /usr/share/zabbix/sql-scripts/mysql/server.sql.gz \
        | mariadb "${DB_NAME}"

    echo "Databazove schema bylo importovano."

else

    echo "Databaze jiz obsahuje tabulky."
    echo "Import preskakuji."

fi

# Konfigurace Zabbix serveru
echo "[6/6] Konfiguruji Zabbix Server..."

if grep -q '^# DBPassword=' /etc/zabbix/zabbix_server.conf; then
    sed -i "s|^# DBPassword=.*|DBPassword=${DB_PASS}|" \
        /etc/zabbix/zabbix_server.conf
elif grep -q '^DBPassword=' /etc/zabbix/zabbix_server.conf; then
    sed -i "s|^DBPassword=.*|DBPassword=${DB_PASS}|" \
        /etc/zabbix/zabbix_server.conf
else
    echo "DBPassword=${DB_PASS}" >> /etc/zabbix/zabbix_server.conf
fi

# Spusteni sluzeb
systemctl enable zabbix-server
systemctl enable zabbix-agent

systemctl restart zabbix-server
systemctl restart zabbix-agent

echo "======================================"
echo " ZABBIX 8.0 LTS NAINSTALOVAN"
echo "======================================"
