Zabbix 8.0 LTS – instalace pomocí Vagrant a shell skriptů
1. Popis projektu

Cílem projektu je automatická instalace a konfigurace monitorovacího systému Zabbix 8.0 LTS pomocí nástroje Vagrant a shell skriptů.

Virtuální stroj používá operační systém Debian 13. Zabbix slouží ke sledování dostupnosti a stavu systému a ke kontrole platnosti TLS certifikátu webové stránky sposdk.cz.

2. Použité technologie
Debian 13
Vagrant
VirtualBox
Zabbix Server 8.0 LTS
Zabbix Agent
MariaDB
Apache 2.4
PHP 8.4
OpenSSL
3. Parametry virtuálního stroje
Parametr	Hodnota
Operační systém	Debian 13
Počet CPU	2
Operační paměť	4 GB (dle nastavení Vagrantfile)
Webový port	8080
SSH port	2206
Databáze	MariaDB
Monitoring	Zabbix 8.0 LTS
4. Struktura projektu
text
projekt/
├── Vagrantfile
├── README.md
├── scripts/
│   ├── install.sh
│   ├── database.sh
│   ├── zabbix.sh
│   └── apache.sh
└── Images/
    ├── hosts.png
    ├── latest-data.png
    ├── certificate.png
    └── services.png

5. Požadavky na instalaci
Nainstalovaný VirtualBox
Nainstalovaný Vagrant
Připojení k internetu
Dostatek volné operační paměti
6. Spuštění projektu

V kořenovém adresáři projektu spusťte:

bash
vagrant validate


Následně spusťte virtuální stroj a automatickou instalaci:

bash
vagrant up


Instalace probíhá automaticky pomocí Shell skriptů definovaných ve Vagrantfile.

Připojení k virtuálnímu stroji:

bash
vagrant ssh

7. Použité instalační skripty
install.sh – aktualizace systému a instalace potřebných balíčků.
database.sh – instalace a konfigurace databáze MariaDB.
zabbix.sh – instalace Zabbix Serveru 8.0 LTS, agenta a příprava databáze.
apache.sh – konfigurace webového serveru Apache a PHP.
8. Přístup k webovému rozhraní

Webové rozhraní Zabbixu je dostupné na adrese:

http://127.0.0.1:8080/zabbix

Přihlašovací účet:

Uživatelské jméno: Admin
Heslo: podle nastavených přihlašovacích údajů instalace
9. Konfigurace monitoringu

V Zabbixu jsou vytvořeny následující hosty:

spos-zabbix8

Monitoruje samotný Debian 13 pomocí klasického Zabbix agenta.

Použitá šablona:

Linux by Zabbix agent
sposdk.cz

Slouží ke sledování platnosti TLS certifikátu webové stránky:

https://sposdk.cz

Vlastní monitorovací položka:

text
sposdk.cert.days


Položka zobrazuje počet dní zbývajících do konce platnosti TLS certifikátu.

Interval kontroly: 1 hodina.

10. Ověření funkčnosti

Stav jednotlivých služeb lze ověřit příkazy:

bash
sudo systemctl status mariadb
sudo systemctl status zabbix-server
sudo systemctl status zabbix-agent
sudo systemctl status apache2


Verzi Zabbix Serveru lze ověřit:

bash
zabbix_server -V


Test vlastní položky agenta:

bash
zabbix_agentd -t sposdk.cert.days


Naměřené hodnoty jsou dostupné v nabídce:

Monitoring → Latest data

11. Opakování instalace

Pro opětovné spuštění provisioningových skriptů:

bash
vagrant provision


Zastavení virtuálního stroje:

bash
vagrant halt


Opětovné spuštění:

bash
vagrant up


Odstranění virtuálního stroje:

bash
vagrant destroy

12. Screenshoty

Ve složce Images/ jsou uloženy skutečné screenshoty dokumentující:

Webové rozhraní Zabbixu.
Seznam vytvořených hostů
Naměřené hodnoty v Latest data.
Kontrolu platnosti TLS certifikátu.
Stav běžících služeb.
13. Závěr

Pomocí nástroje Vagrant a shell skriptů byla vytvořena automatizovaná instalace monitorovacího systému Zabbix 8.0 LTS na Debianu 13.

Systém umožňuje monitorovat samotný server a sledovat platnost TLS certifikátu webové stránky sposdk.cz.