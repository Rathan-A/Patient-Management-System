FROM maven:3.9.9-eclipse-temurin-21 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
# mvn: Maven CLI tool.-B: disables interactive prompts
COPY src ./src
RUN mvn clean package

FROM openjdk:21-jdk AS runner
WORKDIR /app
COPY --from=builder ./app/target/patient-service-0.0.1-SNAPSHOT.jar ./app.jar
# /app/app.jar
EXPOSE 4000
ENTRYPOINT ["java", "-jar", "app.jar"]
# java -jar app.jar