FROM eclipse-temurin:11-jdk

ENV GLASSFISH_HOME=/opt/glassfish6 \
    PATH=/opt/glassfish6/bin:/opt/glassfish6/glassfish/bin:$PATH \
    AS_JAVA="-Xms64m -Xmx256m -XX:MaxMetaspaceSize=128m"

# GlassFish 6.2.5 (Jakarta EE 9.1 — matches the project)
RUN apt-get update && apt-get install -y --no-install-recommends unzip curl \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL -o /tmp/glassfish.zip https://download.eclipse.org/ee4j/glassfish/glassfish-6.2.5.zip \
    && unzip -q /tmp/glassfish.zip -d /opt \
    && rm /tmp/glassfish.zip

# MySQL JDBC driver (Compatible driver for the JDBC pool)
RUN curl -fsSL -o $GLASSFISH_HOME/glassfish/lib/mysql-connector-j-8.0.33.jar \
    https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar

COPY dist/unpopular.war /tmp/unpopular.war

# Strip the embedded glassfish-resources.xml and repoint persistence.xml at a
# GLOBAL JNDI datasource: the JDBC pool is created at startup from environment
# variables instead (see deploy/entrypoint.sh). App-scoped (java:app) JNDI
# resources cannot be created via asadmin, so the datasource is registered
# globally as jdbc/unpopular.
# eclipselink.deploy-on-startup=false stops EclipseLink from opening a DB
# connection while the image is built (the pool holds placeholders then);
# the EntityManagerFactory initialises lazily on first use at runtime.
RUN mkdir -p /tmp/war && cd /tmp/war \
    && jar xf /tmp/unpopular.war \
    && rm -f WEB-INF/glassfish-resources.xml \
    && sed -i 's|java:app/jdbc/unpopular|jdbc/unpopular|g' WEB-INF/classes/META-INF/persistence.xml \
    && sed -i 's|<properties/>|<properties><property name="eclipselink.deploy-on-startup" value="false"/></properties>|' WEB-INF/classes/META-INF/persistence.xml \
    && jar cf /tmp/unpopular.war . \
    && rm -rf /tmp/war

COPY deploy/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Configure the domain AT BUILD TIME (build machines have enough RAM;
# deploying at runtime crashes the 512MB free-tier container). Database
# credentials are placeholders that the entrypoint replaces from the
# environment on startup.
RUN printf 'AS_ADMIN_PASSWORD=\n' > /tmp/pwdfile \
    && asadmin start-domain \
    && (asadmin --passwordfile /tmp/pwdfile delete-jvm-options "-Xmx512m" || true) \
    && (asadmin --passwordfile /tmp/pwdfile create-jvm-options "-Xmx256m" "-XX:MaxMetaspaceSize=128m" || true) \
    && asadmin --passwordfile /tmp/pwdfile create-jdbc-connection-pool \
         --datasourceclassname com.mysql.cj.jdbc.MysqlDataSource \
         --restype javax.sql.DataSource \
         --property "serverName=__DBHOST__:portNumber=__DBPORT__:databaseName=__DBNAME__:User=__DBUSER__:Password=__DBPASS__:zeroDateTimeBehavior=CONVERT_TO_NULL:sslMode=REQUIRED" \
         mysql_ecommerce_db_adminPool \
    && asadmin --passwordfile /tmp/pwdfile create-jdbc-resource \
         --connectionpoolid mysql_ecommerce_db_adminPool jdbc/unpopular \
    && asadmin --passwordfile /tmp/pwdfile deploy --force /tmp/unpopular.war \
    && asadmin --passwordfile /tmp/pwdfile set server.http-service.virtual-server.server.default-web-module=unpopular \
    && asadmin stop-domain \
    && rm /tmp/pwdfile

EXPOSE 8080

ENTRYPOINT ["/entrypoint.sh"]
