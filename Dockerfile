## Estágio de compilação
FROM ubuntu:latest AS builder

## Instalar o JAVA 21 e Maven
RUN apt-get update && apt-get install -y openjdk-21-jdk maven

## Definir o diretório de trabalho
WORKDIR /app

## Copiar o projeto para o container
COPY . .

## Compilar o projeto usando o Maven (sem rodar testes)
RUN mvn clean package -DskipTests

## Estágio de execução
FROM eclipse-temurin:21-jre-jammy

## Definir o diretório de trabalho
WORKDIR /app

## Expor a porta 8080
EXPOSE 8080

## Copiar o JAR gerado para o container
COPY --from=builder /app/target/gamestore-0.0.1-SNAPSHOT.jar app.jar

## Definir o comando de inicialização
ENTRYPOINT ["java", "-jar", "app.jar"]