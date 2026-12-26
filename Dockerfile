# Этап 1: Сборка приложения (Build stage)
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app

# Кэшируем зависимости Maven
COPY pom.xml .
RUN mvn -B dependency:go-offline

# Копируем исходный код и собираем JAR
COPY src ./src
RUN mvn -B clean package -DskipTests

# Этап 2: Финальный образ для запуска
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# Копируем только собранный JAR-файл из build-stage
COPY --from=build /app/target/java_second-1.0-SNAPSHOT.jar weather-service.jar

# Указываем порт
EXPOSE 8080

# Команда запуска приложения
ENTRYPOINT ["java", "-jar", "weather-service.jar"]
