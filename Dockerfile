FROM eclipse-temurin:25-jre
WORKDIR /app
RUN useradd --system --uid 10001 app
COPY target/*.jar app.jar
USER app
EXPOSE 8080
# one time zone for the OS and the JVM (common-core sets the same in the app: AppClock.ZONE)
ENV TZ=Asia/Tashkent
# heap follows the memory limit; an OOM ends the JVM so Kubernetes restarts the pod
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError -Duser.timezone=Asia/Tashkent"
ENTRYPOINT ["java", "-jar", "app.jar"]
