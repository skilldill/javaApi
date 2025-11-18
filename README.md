# Health API

Простое Spring Boot приложение для проверки состояния сервиса (health check).

## Описание

Health API - это минималистичное REST API приложение на Spring Boot, которое предоставляет эндпоинт для проверки состояния сервиса.

## Технологии

- **Java 17**
- **Spring Boot 3.2.0**
- **Maven 3.9.6**
- **Docker**

## Структура проекта

```
javaApi/
├── src/
│   └── main/
│       └── java/
│           └── demo/
│               ├── HealthApiApplication.java
│               └── HealthController.java
├── Dockerfile
├── docker-compose.yml
├── pom.xml
└── README.md
```

## API Endpoints

### GET /health

Возвращает статус приложения.

**Ответ:**
```json
{
  "status": "ok"
}
```

## Запуск приложения

### Локальный запуск

1. Убедитесь, что установлены Java 17 и Maven
2. Соберите проект:
   ```bash
   mvn clean package
   ```
3. Запустите приложение:
   ```bash
   java -jar target/health-api-1.0.jar
   ```

Приложение будет доступно по адресу: `http://localhost:8080`

### Запуск с помощью Docker

#### Использование Docker Compose (рекомендуется)

```bash
docker-compose up --build
```

#### Использование Docker напрямую

1. Соберите образ:
   ```bash
   docker build -t health-api .
   ```

2. Запустите контейнер:
   ```bash
   docker run -p 8080:8080 health-api
   ```

## Проверка работы

После запуска приложения проверьте эндпоинт:

```bash
curl http://localhost:8080/health
```

Ожидаемый ответ:
```json
{"status":"ok"}
```

## Конфигурация

- **Порт приложения:** 8080
- **Контекстный путь:** `/` (по умолчанию)

## Разработка

### Требования

- JDK 17 или выше
- Maven 3.6+
- Docker (опционально, для контейнеризации)

### Сборка

```bash
mvn clean package
```

### Запуск в режиме разработки

```bash
mvn spring-boot:run
```

## Лицензия

Этот проект создан в образовательных целях.

