FROM tomcat:10.1-jdk17

# Step 1: Create a temporary build directory
WORKDIR /app

# Step 2: Copy your entire project
COPY . .

# Step 3: Compile Java files including the Servlet API in the classpath
RUN mkdir -p WEB-INF/classes
RUN javac -cp "src/main/webapp/WEB-INF/lib/*" -d WEB-INF/classes src/main/java/com/skilllink/*.java

# Step 4: Move everything to Tomcat's webapps
RUN cp -r src/main/webapp/* /usr/local/tomcat/webapps/ROOT/
RUN cp -r WEB-INF/classes /usr/local/tomcat/webapps/ROOT/WEB-INF/

EXPOSE 8080
CMD ["catalina.sh", "run"]