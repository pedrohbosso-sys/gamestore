##Estagio de compilação
##Usa uma imagem do linux para compilar o preojeto
FROM ubuntu:latest AS builder

##Instalar o JAVA 21
RUN apt-get update 
RUN apt-get install -y openjdk-21-jdk maven

##Instalar o Maven
RUN apt-get install -y maven

## Copy do projeto para o container
COPY . .

## Compilar o projeto usando o Maven
RUN mvn clean install

##Execução do projeto
FROM eclipse-temurin:21-jre-jammy
 
##Expor a porta 8080
EXPOSE 8080

## COPIAR UM ARQUIVO JAR PARA O CONTAINER
COPY --from=builder /target/gamestore-0.0.1-SNAPSHOT.jar app.jar

##DEFINIR O COMANDO DE INICIALIZAÇÃO DO CONTAINER
ENTRYPOINT ["java", "-jar", "app.jar"]