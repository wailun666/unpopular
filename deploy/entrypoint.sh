#!/bin/bash
set -e

ASADMIN="$GLASSFISH_HOME/glassfish/bin/asadmin"
PWFILE=/tmp/asadmin-pwdfile

# Fresh GlassFish domain has an empty admin password
printf 'AS_ADMIN_PASSWORD=\n' > "$PWFILE"

echo "==> Starting GlassFish domain1"
$ASADMIN start-domain

echo "==> Creating JDBC pool from environment"
# sslMode=REQUIRED encrypts the connection (TiDB Cloud requires TLS) without
# certificate verification, which needs no truststore setup.
$ASADMIN --passwordfile "$PWFILE" create-jdbc-connection-pool \
  --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
  --restype javax.sql.DataSource \
  --property "serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED" \
  mysql_ecommerce_db_adminPool || echo "pool already exists, continuing"

echo "==> Creating JNDI resource java:app/jdbc/unpopular"
$ASADMIN --passwordfile "$PWFILE" create-jdbc-resource \
  --connectionpoolid mysql_ecommerce_db_adminPool java:app/jdbc/unpopular || echo "resource already exists, continuing"

echo "==> Deploying unpopular.war"
$ASADMIN --passwordfile "$PWFILE" deploy --force /tmp/unpopular.war

echo "==> Ready"
tail -f "$GLASSFISH_HOME/glassfish/domains/domain1/logs/server.log"
