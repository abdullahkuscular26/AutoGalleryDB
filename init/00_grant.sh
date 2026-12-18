#!/bin/bash
set -e

# Configure database permissions for the development and application users.
# Password values are supplied through the local .env file used by Docker Compose.

mysql --protocol=socket -uroot -p"${MYSQL_ROOT_PASSWORD}" <<SQL
GRANT ALL PRIVILEGES ON AutoGalleryDB.* TO 'project'@'%';

CREATE USER IF NOT EXISTS 'autogallery_app'@'%' IDENTIFIED BY '${MYSQL_APP_PASSWORD}';
GRANT SELECT, INSERT, UPDATE, DELETE ON AutoGalleryDB.* TO 'autogallery_app'@'%';
SQL
