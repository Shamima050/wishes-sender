FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY . .
RUN chmod +x mvnw && ./mvnw -q -DskipTests package

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/wishes-sender-1.2.0.jar app.jar
ENV JAVA_OPTS="-Xmx350m"
CMD ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
