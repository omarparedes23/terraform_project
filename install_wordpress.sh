#!/bin/bash

exec > /var/log/user-data.log 2>&1
set -ex

sudo yum update -y

sudo amazon-linux-extras enable php8.0
sudo yum install -y \
    httpd \
    mod_php \
    wget \
    php-cli \
    php-pdo \
    php-mysqlnd \
    php-gd \
    php-xml \
    php-mbstring \
    unzip

cat <<EOF | sudo tee /etc/httpd/conf.d/php.conf
<FilesMatch \.php$>
    SetHandler application/x-httpd-php
</FilesMatch>

AddType text/html .php
DirectoryIndex index.php index.html
EOF

sudo rm -rf /var/www/html/*

wget -O /tmp/latest.tar.gz https://wordpress.org/latest.tar.gz
sudo tar -xzf /tmp/latest.tar.gz -C /tmp
sudo mv /tmp/wordpress/* /var/www/html/
sudo rm -rf /tmp/latest.tar.gz /tmp/wordpress

cd /var/www/html/
sudo cp wp-config-sample.php wp-config.php

sudo sed -i "s/database_name_here/${db_name}/" wp-config.php
sudo sed -i "s/username_here/${db_username}/" wp-config.php
sudo sed -i "s/password_here/${db_password}/" wp-config.php
sudo sed -i "s/localhost/${db_endpoint}/" wp-config.php

sudo chown -R apache:apache /var/www/html/
sudo find /var/www -type d -exec chmod 2775 {} \;
sudo find /var/www -type f -exec chmod 0664 {} \;

sudo rm -f /etc/httpd/conf.d/welcome.conf

sudo systemctl enable httpd
sudo systemctl restart httpd
