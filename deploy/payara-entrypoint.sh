#!/bin/bash
# Payara Micro entrypoint: build the datasource preboot file from environment
# variables, then start the embedded server with the app deployed at /unpopular.
set -u
PORT="${PORT:-8080}"

cat > /tmp/preboot.asadmin <<EOF
create-jdbc-connection-pool --datasourceclassname=com.mysql.cj.jdbc.MysqlDataSource --restype=javax.sql.DataSource --property=serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED:connectTimeout=15000:socketTimeout=30000 mysql_ecommerce_db_adminPool
create-jdbc-resource --connectionpoolid=mysql_ecommerce_db_adminPool jdbc/unpopular
EOF

echo "==> Starting Payara Micro on port ${PORT}"
echo "==> Database: ${DB_USER}@${DB_HOST}:${DB_PORT}/${DB_NAME}"

exec java -Xmx160m -XX:MaxMetaspaceSize=128m -XX:+UseSerialGC \
  -XX:TieredStopAtLevel=1 -Xss512k \
  -jar /opt/payara-micro.jar \
  --addlibs /opt/mysql-connector.jar \
  --prebootcommandfile /tmp/preboot.asadmin \
  --deploy /tmp/unpopular.war \
  --port "${PORT}" \
  --nohazelcast --nocluster --maxhttpthreads 8
