# mission-link-eu
# AGPL-3.0. Server built from this tree, notices kept.
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /src
COPY . .
RUN mvn -q -B -DskipTests package

FROM eclipse-temurin:17-jre

RUN useradd -r -u 10001 -m yamcs
WORKDIR /opt/yamcs
COPY --from=build /src/yamcs-server/target/*.jar /opt/yamcs/yamcs-server.jar
COPY --from=build /src/yamcs-web/target/yamcs-web*.war /opt/yamcs/yamcs-web.war

RUN mkdir -p /data && chown -R yamcs:yamcs /data /opt/yamcs
USER yamcs

ENV YAMCS_DATA=/data
EXPOSE 8090 5445
ENTRYPOINT ["java", "-jar", "/opt/yamcs/yamcs-server.jar"]
