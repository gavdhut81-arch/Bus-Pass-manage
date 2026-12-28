FROM tomcat:9.0-jdk17
COPY WebContent /usr/local/tomcat/webapps/BusPass
COPY src /tmp/src
RUN mkdir -p /usr/local/tomcat/webapps/BusPass/WEB-INF/classes && \
    javac -cp "/usr/local/tomcat/lib/*" \
    -d /usr/local/tomcat/webapps/BusPass/WEB-INF/classes \
    /tmp/src/com/buspass/*.java
EXPOSE 8080