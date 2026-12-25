FROM tomcat:9.0-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY src/main/webapp /usr/local/tomcat/webapps/ROOT
COPY src/main/java /tmp/src

RUN cd /usr/local/tomcat/webapps/ROOT/WEB-INF \
 && mkdir -p classes \
 && javac -encoding UTF-8 \
    -cp "/usr/local/tomcat/lib/*:lib/*" \
    -d classes $(find /tmp/src -name '*.java') \
 && rm -f lib/javax.servlet-api-4.0.1.jar

ENV CATALINA_OPTS="-Xmx256m"
EXPOSE 8080