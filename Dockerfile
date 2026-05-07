# Step 1: Use the official Tomcat 10 image with JDK 17
FROM tomcat:10.1-jdk17

# Step 2: Remove the default Tomcat webapps (ROOT, examples, etc.)
RUN rm -rf /usr/local/tomcat/webapps/*

# Step 3: Copy your project files into the Tomcat ROOT directory
# This moves your JSPs, CSS, and WEB-INF/lib into the server
COPY ./src/main/webapp /usr/local/tomcat/webapps/ROOT/

# Step 4: Inform Railway that the app runs on port 8080
EXPOSE 8080

# Step 5: Start the Tomcat server
CMD ["catalina.sh", "run"]