# Service: orders-api
# Owner: team-orders
# Image: registry.sg-vul-app.example/orders-api
ARG APP_VERSION=1.10.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:17.0.11-alpine3.19
LABEL org.opencontainers.image.title="orders-api-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
