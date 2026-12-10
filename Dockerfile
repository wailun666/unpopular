FROM eclipse-temurin:17-jdk

# Payara Micro 6: GlassFish-derived embedded Jakarta EE server — identical
# EclipseLink JPA / JTA behaviour to the GlassFish 6 the project was built
# on, but a fraction of the memory (fits the free 512MB tier).
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL -o /opt/payara-micro.jar https://repo1.maven.org/maven2/fish/payara/extras/payara-micro/6.2025.9/payara-micro-6.2025.9.jar \
    && curl -fsSL -o /opt/mysql-connector.jar https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar

COPY dist/unpopular.war /tmp/unpopular.war

# Repoint persistence.xml at the global JNDI datasource; the JDBC pool is
# created from environment variables at startup (see payara-entrypoint.sh).
RUN mkdir -p /tmp/war && cd /tmp/war \
    && jar xf /tmp/unpopular.war \
    && rm -f WEB-INF/glassfish-resources.xml \
    && sed -i 's|java:app/jdbc/unpopular|jdbc/unpopular|g' WEB-INF/classes/META-INF/persistence.xml \
    && jar cf /tmp/unpopular.war . \
    && rm -rf /tmp/war

COPY deploy/payara-entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080

ENTRYPOINT ["/entrypoint.sh"]
