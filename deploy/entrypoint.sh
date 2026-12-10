#!/bin/bash
set -e

DOMAIN_XML="$GLASSFISH_HOME/glassfish/domains/domain1/config/domain.xml"

# The domain is pre-configured at image build time (pool, JNDI resource,
# deployed app). Only the database credentials are injected at runtime.
echo "==> Applying database credentials to the domain config"
sed -i \
  -e "s|__DBHOST__|${DB_HOST}|g" \
  -e "s|__DBPORT__|${DB_PORT}|g" \
  -e "s|__DBNAME__|${DB_NAME}|g" \
  -e "s|__DBUSER__|${DB_USER}|g" \
  -e "s|__DBPASS__|${DB_PASS}|g" \
  "$DOMAIN_XML"

echo "==> Starting pre-configured domain in the foreground"
exec "$GLASSFISH_HOME/glassfish/bin/asadmin" start-domain --verbose
