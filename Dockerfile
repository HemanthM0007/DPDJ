
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY Main.class .

EXPOSE 5000

CMD ["java", "Main"]
