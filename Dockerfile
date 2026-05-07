FROM tomcat:10.1-jdk17

# Step 1: Create a build area
WORKDIR /app

# Step 2: Copy everything from your GitHub
COPY . .

# Step 3: Manual compilation
# This uses the jars you put in lib (mysql and servlet-api) to compile your code
RUN mkdir -p WEB-INF/classes
RUN javac -cp "src/main/webapp/WEB-INF/lib/*" -d WEB-INF/classes src/main/java/com/skilllink/*.java

# Step 4: Final assembly into Tomcat
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/
RUN cp -r src/main/webapp/* /usr/local/tomcat/webapps/ROOT/
RUN cp -r WEB-INF/classes /usr/local/tomcat/webapps/ROOT/WEB-INF/

EXPOSE 8080
CMD ["catalina.sh", "run"]