# Unpopular — E-Commerce System

An e-commerce web application with a customer storefront and an admin/staff
backend, built with Java Servlet/JSP.

- Course: AMIT3083 GUI and Web Application Programming (Diploma, Year 2 Semester 3)
- Architecture: MVC, Jakarta EE 9.1

## Tech stack

- Java JDK 11
- Jakarta EE 9.1 (Servlet, JSP, JPA/JPQL)
- GlassFish Server 6.2.5
- MySQL (`ecommerce_db`)

## Project layout

```
src/          Java sources (servlets, controllers, JPA entities)
web/          JSP pages and static assets
db/           ecommerce_db.sql (schema + sample data)
dist/         Pre-built unpopular.war (deployment artifact)
nbproject/    NetBeans project files
```

## Local setup

1. Import `db/ecommerce_db.sql` into MySQL (schema `ecommerce_db`).
2. Open the project in NetBeans and run on GlassFish 6.2.5.
3. The database connection is configured in
   `web/WEB-INF/glassfish-resources.xml` (JNDI `java:app/jdbc/unpopular`).

## Deployment

The app is deployed as a Docker container running GlassFish with the JDBC
pool configured from environment variables (`DB_HOST`, `DB_PORT`, `DB_NAME`,
`DB_USER`, `DB_PASS`). See the deployment configuration for details.

## Live demo

- https://unpopular-zbkn.onrender.com/unpopular/
