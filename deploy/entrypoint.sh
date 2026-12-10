#!/bin/bash
# Single-start sequence: the memory cap is pre-set in domain.xml at build time,
# so the server boots once, we deploy, and then keep streaming its log.
# No set -e: the container must never crash-loop.
ASADMIN="$GLASSFISH_HOME/glassfish/bin/asadmin"
PWFILE=/tmp/asadmin-pwdfile
printf 'AS_ADMIN_PASSWORD=\n' > "$PWFILE"

echo "==> Starting GlassFish (single boot, memory cap already applied)"
$ASADMIN start-domain || { echo "FAILED: start-domain"; }

echo "==> Creating JDBC pool from environment (TLS required for TiDB Cloud)"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property "serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED" \
  mysql_ecommerce_db_adminPool || echo "pool may already exist, continuing"

echo "==> Testing the pool connection to the database"
$ASADMIN --passwordfile "$PWFILE" ping-connection-pool mysql_ecommerce_db_adminPool \
  || echo "POOL PING FAILED - deploy will likely fail"

echo "==> Creating JNDI resource jdbc/unpopular"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-resource \
  --connectionpoolid mysql_ecommerce_db_adminPool jdbc/unpopular || echo "resource may already exist, continuing"

echo "==> Deploying unpopular.war"
if ! $ASADMIN --passwordfile "$PWFILE" deploy --force /tmp/unpopular.war; then
  echo "==> DEPLOY FAILED - server.log tail:"
  tail -120 "$GLASSFISH_HOME/glassfish/domains/domain1/logs/server.log" || true
fi

echo "==> Serving the app at the context root"
$ASADMIN --passwordfile "$PWFILE" set server.http-service.virtual-server.server.default-web-module=unpopular || true

echo "==> Streaming server log"
tail -f "$GLASSFISH_HOME/glassfish/domains/domain1/logs/server.log"
