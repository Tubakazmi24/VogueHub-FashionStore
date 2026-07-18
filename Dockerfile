# Step 1: Tell the cloud to use Maven with Java 17 to compile your code
FROM maven:3.8.8-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Step 2: Move the compiled app into a Tomcat 11 web server
FROM tomcat:11.0-jdk17-openjdk-slim
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your built web application into Tomcat's main folder
COPY --from=build /app/target/ecommerce-app.war /usr/local/tomcat/webapps/ROOT.war

# Open up port 8080 for web traffic
EXPOSE 8080
CMD ["catalina.sh", "run"]
