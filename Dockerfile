# --- Etapa 1: Construcción ---
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copiar el archivo pom.xml para descargar las dependencias (optimiza la caché de Docker)
COPY pom.xml .
RUN mvn dependency:go-offline

# Copiar el código fuente y compilar el proyecto
COPY src ./src
RUN mvn clean package -DskipTests

# --- Etapa 2: Ejecución ---
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copiar el jar generado desde la etapa de construcción
COPY --from=build /app/target/demo-0.0.1-SNAPSHOT.jar app.jar

# Exponer el puerto por defecto de Spring Boot
EXPOSE 8080

# Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]