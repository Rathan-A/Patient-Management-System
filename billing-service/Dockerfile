FROM maven:3.9.9-eclipse-temurin-21 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
# mvn: Maven CLI tool.-B: disables interactive prompts
COPY src ./src
RUN mvn clean package

FROM openjdk:21-jdk AS runner
WORKDIR /app
COPY --from=builder ./app/target/billing-service-0.0.1-SNAPSHOT.jar ./app.jar
# /app/app.jar
EXPOSE 4001
EXPOSE 9001
#It does not publish the ports to the host machine by itself — it just tells Docker that the container intends to use these ports.
ENTRYPOINT ["java", "-jar", "app.jar"]
# java -jar app.jar