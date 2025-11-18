# Этап 1: сборка приложения
FROM maven:3.9.6-eclipse-temurin-17 AS build

WORKDIR /app

# Копируем весь проект
COPY pom.xml .
COPY src ./src

# Сборка jar И перепаковка boot-jar (важно!)
RUN mvn clean package spring-boot:repackage -DskipTests

# Этап 2: минимальный образ для запуска
FROM eclipse-temurin:17-jre

WORKDIR /app

# Копируем итоговый Boot JAR (он всегда будет единственным самым большим)
COPY --from=build /app/target/*jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]