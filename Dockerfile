# Stage 1: Build the Maven application using stable official OpenJDK
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Deploy inside stable official Tomcat 11 image
FROM tomcat:11.0-jre17-temurin-slim
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy the built WAR file from the build stage into Tomcat root
COPY --from=build /app/target/ecommerce-app.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
