# Use a lightweight JDK base image
FROM eclipse-temurin:17-jdk

# Set the working directory in the container
WORKDIR /app

# Copy the JAR file from the local target folder to the container
# Replace 'my-app-0.0.1-SNAPSHOT.jar' with your actual JAR name
COPY target/*.jar app.jar

# Expose the default Spring Boot port
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]
