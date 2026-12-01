FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml ./
COPY src ./src
RUN mvn -B -ntp package
RUN jlink --add-modules java.base,java.desktop,java.instrument,java.logging,java.management,java.naming,java.net.http,java.security.jgss,java.sql,jdk.crypto.ec,jdk.unsupported,jdk.zipfs --strip-debug --no-man-pages --no-header-files --compress=2 --output /jre

FROM ubuntu:24.04
WORKDIR /app
COPY --from=build /jre /opt/java
COPY --from=build /src/target/spring-docker-guide.jar ./app.jar
USER 10001:10001
EXPOSE 8080
ENTRYPOINT ["/opt/java/bin/java", "-Xmx96m", "-XX:+UseSerialGC", "-XX:+ExitOnOutOfMemoryError", "-jar", "/app/app.jar"]
