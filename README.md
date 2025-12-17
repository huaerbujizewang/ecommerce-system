# 基于 Docker 的电商数据管理系统

## 项目概述
本项目是一个前后端分离的电商管理系统，采用全容器化部署。
- **前端**: Nginx + HTML/JS (端口 8081)
- **后端**: Spring Boot + RESTful API (CRUD完整)
- **数据库**: MySQL 8.0 (持久化存储)
- **监控**: Prometheus + Grafana (APM 监控)

## 快速开始

### 1. 启动服务
在项目根目录下运行：
\`\`\`bash
docker-compose up -d --build
\`\`\`

### 2. 访问地址
- **前端页面**: http://localhost:8081
- **后端接口**: http://localhost:8081/api/products
- **Prometheus**: http://localhost:9090
- **Grafana**: http://localhost:3000 (默认账号密码 admin/admin)

## 架构说明
1. **Frontend**: 基于 Alpine Nginx 镜像，体积小，配置了健康检查。
2. **Backend**: 采用 Maven 多阶段构建，最终镜像仅包含 JRE 和 Jar 包。
3. **Network**: 所有服务处于 `app-network` 自定义网络，内部通过服务名 DNS 通信。
4. **Resilience**: 配置了 `depends_on` 和 `healthcheck`，确保数据库启动后再启动后端。

## 自动化测试与 CI/CD
- 包含 JUnit 单元测试。
- `Jenkinsfile` 定义了 Build -> Test -> Deploy 的完整流水线。
大大大