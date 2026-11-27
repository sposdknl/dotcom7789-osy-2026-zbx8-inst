
#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "=================================="
echo " ZABBIX 8.0 LTS - INSTALACE"
echo " Debian 13"
echo "=================================="

apt-get update
apt-get upgrade -y

apt-get install -y \
    curl \
    wget \
    gnupg \
    ca-certificates \
    lsb-release \
    apache2 \
    mariadb-server \
    php \
    libapache2-mod-php \
    php-mysql \
    php-gd \
    php-xml \
    php-bcmath \
    php-mbstring \
    php-ldap \
    php-curl \
    php-zip \
    php-common

echo "Zakladni balicky byly nainstalovany."

systemctl enable apache2
systemctl enable mariadb

systemctl start mariadb
systemctl start apache2

echo "Zakladni instalace dokoncena."
