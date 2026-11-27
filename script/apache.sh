
#!/bin/bash
set -euo pipefail

echo "Konfiguruji Apache..."

a2enconf zabbix
a2enmod php8.4

systemctl enable apache2
systemctl restart apache2

echo "Apache byl nakonfigurovan."
