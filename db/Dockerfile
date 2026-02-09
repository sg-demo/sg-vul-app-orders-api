# syntax=docker/dockerfile:1
# Service: orders-api
# Owner: team-orders
FROM postgres:17
LABEL org.opencontainers.image.title="orders-api-db"
ENV POSTGRES_DB=orders_api
ENV PGDATA=/var/lib/postgresql/data/pgdata
WORKDIR /docker-entrypoint-initdb.d
COPY db/init.sql /docker-entrypoint-initdb.d/01-init.sql
RUN mkdir -p /var/lib/postgresql/data/pgdata
EXPOSE 5432
CMD ["postgres"]
