FROM eclipse-temurin:21-jdk-jammy
WORKDIR /app
COPY target/site-0.0.1-SNAPSHOT.jar app.jar
RUN useradd --system appuser
USER appuser
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
