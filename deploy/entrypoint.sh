#!/bin/bash
set -e

ASADMIN="$GLASSFISH_HOME/glassfish/bin/asadmin"
PWFILE=/tmp/asadmin-pwdfile

# Fresh GlassFish domain has an empty admin password
printf 'AS_ADMIN_PASSWORD=\n' > "$PWFILE"

echo "==> Starting GlassFish domain1"
$ASADMIN start-domain

echo "==> Reducing JVM memory for the free-tier container"
$ASADMIN --passwordfile "$PWFILE" delete-jvm-options "-Xmx512m" > /dev/null 2>&1 || true
$ASADMIN --passwordfile "$PWFILE" create-jvm-options "-Xmx256m" "-XX:MaxMetaspaceSize=128m" > /dev/null 2>&1 || true

echo "==> Creating JDBC pool from environment"
# sslMode=REQUIRED encrypts the connection (TiDB Cloud requires TLS) without
# certificate verification, which needs no truststore setup.
$ASADMIN --passwordfile "$PWFILE" create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property "serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED" \
  mysql_ecommerce_db_adminPool || echo "pool already exists, continuing"

echo "==> Creating JNDI resource jdbc/unpopular (global)"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-resource \
  --connectionpoolid mysql_ecommerce_db_adminPool jdbc/unpopular || echo "resource already exists, continuing"

echo "==> Deploying unpopular.war"
if ! $ASADMIN --passwordfile "$PWFILE" deploy --force /tmp/unpopular.war; then
  echo "==> DEPLOY FAILED - last server log lines:"
  tail -80 "$GLASSFISH_HOME/glassfish/domains/domain1/logs/server.log" || true
fi

echo "==> Serving the app at the context root"
$ASADMIN --passwordfile "$PWFILE" set server.http-service.virtual-server.server.default-web-module=unpopular || true

echo "==> Restarting domain in the foreground (container dies with the server, logs stream to stdout)"
$ASADMIN stop-domain
exec $ASADMIN start-domain --verbose
