FROM drupal:8-php7.4-apache

# Installation des dépendances système requises par Composer et OpenideaL
RUN apt-get update && apt-get install -y git unzip libpng-dev mariadb-client \
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

WORKDIR /var/www

# Nettoyage du dossier par défaut d'Apache
RUN rm -rf /var/www/html

# Téléchargement d'OpenideaL via Composer (sans limite de mémoire pour éviter les crashs d'install)
RUN COMPOSER_MEMORY_LIMIT=-1 composer create-project linnovate/openideal-composer openideal --no-interaction

# Liaison du dossier web d'OpenideaL vers la racine d'Apache
RUN ln -s /var/www/openideal/web /var/www/html

# Droits d'écriture indispensables pour l'installateur Drupal
RUN chown -R www-data:www-data /var/www/openideal/web/sites/default

EXPOSE 80