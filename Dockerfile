FROM eclipse-temurin:11-jre
COPY target/experiment5-jenkins-hello-1.0-SNAPSHOT.jar /app/app.jar
ENTRYPOINT ["java","-jar","/app/app.jar"]