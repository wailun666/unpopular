#!/bin/bash
# Payara Micro entrypoint with cold-start retries.
#
# Free-tier cold starts chain together: Render spins the container down after
# ~15 min idle, and the TiDB Serverless database also scales to zero. On the
# first boot the deploy can fail because the database is still waking, and
# Payara then keeps serving 404s with no app. Solution: start Payara, wait
# for the app page; if it never appears, restart Payara (attempt 2 connects
# to an already-awake database).
set -u
PORT="${PORT:-8080}"

cat > /tmp/preboot.asadmin <<EOF
create-jdbc-connection-pool --datasourceclassname=com.mysql.cj.jdbc.MysqlDataSource --restype=javax.sql.DataSource --property=serverName=${DB_HOST}:portNumber=${DB_PORT}:databaseName=${DB_NAME}:User=${DB_USER}:Password=${DB_PASS}:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED:connectTimeout=30000:socketTimeout=60000 mysql_ecommerce_db_adminPool
create-jdbc-resource --connectionpoolid=mysql_ecommerce_db_adminPool jdbc/unpopular
EOF

JPID=""

start_payara() {
  # Tight memory budget: the free tier has 512MB and the platform OOM-kills
  # the container if RSS spikes, so keep heap/metaspace/code-cache small.
  java -Xmx128m -XX:MaxMetaspaceSize=96m -XX:ReservedCodeCacheSize=32m \
    -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xss512k \
    -jar /opt/payara-micro.jar \
    --addlibs /opt/mysql-connector.jar \
    --prebootcommandfile /tmp/preboot.asadmin \
    --deploy /app/unpopular.war \
    --port "${PORT}" \
    --nohazelcast --nocluster --maxhttpthreads 5 &
  JPID=$!
}

wait_for_app() {
  # Up to ~240s: Payara boots in ~35s, but deploys can be slower when the
  # database is waking from scale-to-zero.
  for i in $(seq 1 80); do
    sleep 3
    code=$(curl -s -o /dev/null -w "%{http_code}" -L --max-time 5 \
      "http://127.0.0.1:${PORT}/unpopular/" 2>/dev/null)
    if [ "$code" = "200" ]; then
      echo "==> App is live (attempt ${i}x3s)"
      return 0
    fi
    kill -0 "$JPID" 2>/dev/null || { echo "==> Payara process exited"; return 1; }
  done
  echo "==> App did not come up in time"
  return 1
}

echo "==> Starting Payara Micro on port ${PORT}"
echo "==> Database: ${DB_USER}@${DB_HOST}:${DB_PORT}/${DB_NAME}"

for attempt in 1 2 3; do
  echo "==> Boot attempt ${attempt}"
  start_payara
  if wait_for_app; then
    wait "$JPID"
    exit 0
  fi
  kill -9 "$JPID" 2>/dev/null
  wait "$JPID" 2>/dev/null
  sleep 5
done

echo "==> All boot attempts failed; exiting so the platform restarts the service"
exit 1
