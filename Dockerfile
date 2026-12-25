FROM eclipse-temurin:25-jre
WORKDIR /app
RUN useradd --system --uid 10001 app
COPY target/*.jar app.jar
USER app
EXPOSE 8080
# heap follows the memory limit; an OOM ends the JVM so Kubernetes restarts the pod
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError"
ENTRYPOINT ["java", "-jar", "app.jar"]
