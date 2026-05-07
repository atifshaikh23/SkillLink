# Stage 1: Build
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app
COPY src/ src/
# Compile Java sources against the Servlet API and MySQL connector
RUN mkdir -p build/classes && \
    javac -d build/classes \
      -cp "src/main/webapp/WEB-INF/lib/*" \
      --add-modules java.sql \
      -source 21 -target 21 \
      src/main/java/com/skilllink/*.java

# Stage 2: Package and Run with Tomcat
FROM tomcat:10.1-jdk21-temurin
# Remove default webapps
RUN rm -rf /usr/local/tomcat/webapps/*
# Create the WAR structure
COPY --from=build /app/build/classes/ /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/
COPY src/main/webapp/ /usr/local/tomcat/webapps/ROOT/
# Expose the port Railway provides
ENV PORT=8080
EXPOSE 8080
CMD ["catalina.sh", "run"]