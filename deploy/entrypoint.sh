#!/bin/bash
# asadmin start-domain blocks in the foreground inside a container (no TTY),
# so the domain is started in the background and the script waits for the
# HTTP port before running the deploy steps.
# No set -e: the container must never crash-loop.
ASADMIN="$GLASSFISH_HOME/glassfish/bin/asadmin"
PWFILE=/tmp/asadmin-pwdfile
printf 'AS_ADMIN_PASSWORD=\n' > "$PWFILE"

echo "==> Starting GlassFish in the background (memory cap pre-applied)"
$ASADMIN start-domain --verbose > /tmp/das.log 2>&1 &

echo "==> Waiting for GlassFish to accept connections on 8080"
for i in $(seq 1 60); do
  if curl -s -o /dev/null --max-time 2 http://127.0.0.1:8080/; then
    echo "==> GlassFish is up (after ~$((i * 3))s)"
    break
  fi
  sleep 3
done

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
tail -f /tmp/das.log
