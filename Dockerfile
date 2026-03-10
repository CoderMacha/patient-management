##FROM maven:3.9.9-eclipse-temurin-21 AS builder
##
##WORKDIR /app
##
##COPY pom.xml .
##
##RUN mvn dependency:go-offline -B
##
##COPY src ./src
##
##RUN mvn clean package
##
##FROM eclipse-temurin:21-jdk AS runner
##
##WORKDIR /app
#
#COPY --from=builder ./app/target/patient-service-0.01-SNAPSHOT.jar ./app.jar
#EXPOSE 4000
#
#ENTRYPOINT ["java","-jar","app.jar"]
#

FROM maven:3.9.9-eclipse-temurin-21 AS builder

WORKDIR /app

COPY . .

RUN mvn -pl patient-service -am clean package -DskipTests

FROM eclipse-temurin:21-jdk

WORKDIR /app

COPY --from=builder /app/patient-service/target/*.jar app.jar

EXPOSE 4000

ENTRYPOINT ["java","-jar","app.jar"]