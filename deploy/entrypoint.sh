#!/bin/bash
set -e

ASADMIN="$GLASSFISH_HOME/glassfish/bin/asadmin"
PWFILE=/tmp/asadmin-pwdfile
printf 'AS_ADMIN_PASSWORD=\n' > "$PWFILE"

echo "==> Starting GlassFish (initial boot, creates domain)"
$ASADMIN start-domain

echo "==> Capping JVM memory for the free-tier container"
# jvm-options must be one colon-joined argument; the cap only applies after a
# domain restart, so restart before deploying.
$ASADMIN --passwordfile "$PWFILE" delete-jvm-options "-Xmx512m" > /dev/null 2>&1 || true
$ASADMIN --passwordfile "$PWFILE" create-jvm-options "-Xmx256m:-XX:MaxMetaspaceSize=128m" > /dev/null 2>&1 || true
$ASADMIN stop-domain
$ASADMIN start-domain

echo "==> Creating JDBC pool from environment (TLS required for TiDB Cloud)"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property "serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED" \
  mysql_ecommerce_db_adminPool || echo "pool already exists, continuing"

echo "==> Creating JNDI resource jdbc/unpopular"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-resource \
  --connectionpoolid mysql_ecommerce_db_adminPool jdbc/unpopular || echo "resource already exists, continuing"

echo "==> Deploying unpopular.war"
if ! $ASADMIN --passwordfile "$PWFILE" deploy --force /tmp/unpopular.war; then
  echo "==> DEPLOY FAILED - server.log tail:"
  tail -100 "$GLASSFISH_HOME/glassfish/domains/domain1/logs/server.log" || true
fi

echo "==> Serving the app at the context root"
$ASADMIN --passwordfile "$PWFILE" set server.http-service.virtual-server.server.default-web-module=unpopular || true

echo "==> Restarting domain in the foreground (logs stream to stdout)"
$ASADMIN stop-domain || true
exec $ASADMIN start-domain --verbose
