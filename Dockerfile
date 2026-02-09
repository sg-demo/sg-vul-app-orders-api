# Service: orders-api
# Owner: team-orders
# Image: registry.sg-vul-app.example/orders-api
ARG APP_VERSION=1.10.0
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:17.0.8_7-jdk-focal AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:17.0.8_7-jre-focal
WORKDIR /opt/app
COPY --from=build /src/target/orders-api.jar /opt/app/orders-api.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/orders-api.jar"]
