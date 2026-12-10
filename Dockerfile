FROM eclipse-temurin:17-jdk

# Payara Micro 6: GlassFish-derived embedded Jakarta EE server — identical
# EclipseLink JPA / JTA behaviour to the GlassFish 6 the project was built
# on, but a fraction of the memory (fits the free 512MB tier).
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL -o /opt/payara-micro.jar https://repo1.maven.org/maven2/fish/payara/extras/payara-micro/6.2025.9/payara-micro-6.2025.9.jar \
    && curl -fsSL -o /opt/mysql-connector.jar https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.0.33/mysql-connector-j-8.0.33.jar

# NOTE: the deployment MUST live outside /tmp — container runtimes commonly
# mount a tmpfs over /tmp, which hides files baked into the image there.
COPY dist/unpopular.war /app/unpopular.war

# Repoint persistence.xml at the global JNDI datasource; the JDBC pool is
# created from environment variables at startup (see payara-entrypoint.sh).
RUN mkdir -p /app/war && cd /app/war \
    && jar xf /app/unpopular.war \
    && rm -f WEB-INF/glassfish-resources.xml \
    && sed -i 's|java:app/jdbc/unpopular|jdbc/unpopular|g' WEB-INF/classes/META-INF/persistence.xml \
    && jar cf /app/unpopular.war . \
    && cd /app && rm -rf /app/war

COPY deploy/payara-entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080

ENTRYPOINT ["/entrypoint.sh"]
