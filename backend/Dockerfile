# 第一阶段：使用 Maven 镜像构建项目
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
# 打包项目，跳过测试
RUN mvn clean package -DskipTests

# 第二阶段：使用轻量级 JRE 运行项目
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
# 从第一阶段复制生成的 jar 包
COPY --from=builder /app/target/*.jar app.jar

ENV DB_USER=root
ENV DB_PASSWORD=root

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]