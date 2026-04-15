FROM tomcat:10.1-jdk21-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

WORKDIR /usr/local/tomcat/webapps/todo-app

COPY src/main/webapp/ ./
COPY src/main/java /tmp/src
COPY ojdbc17.jar WEB-INF/lib/ojdbc17.jar

RUN mkdir -p WEB-INF/classes \
    && javac \
        -cp "/usr/local/tomcat/lib/servlet-api.jar:WEB-INF/lib/ojdbc17.jar" \
        -d WEB-INF/classes \
        $(find /tmp/src -name "*.java") \
    && rm -rf /tmp/src

EXPOSE 8080

CMD ["catalina.sh", "run"]
