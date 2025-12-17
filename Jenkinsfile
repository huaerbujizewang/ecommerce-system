pipeline {
    agent any
    
    environment {
        DOCKER_IMAGE = "my-ecommerce-backend"
    }

    stages {
        stage('Pull Code') {
            steps {
                echo 'Checking out code from Git...'
                checkout scm
            }
        }
        
        stage('Unit Test') {
            steps {
                echo 'Running Unit Tests...'
                // 在实际Jenkins环境中，这里会运行 mvn test
                // 这里用 docker 运行 maven 来测试，模拟真实环境
                bat 'docker run --rm -v "%cd%/backend:/app" -w /app maven:3.9-eclipse-temurin-17 mvn test'
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Backend Image...'
                script {
                    bat "docker build -t ${DOCKER_IMAGE}:${env.BUILD_ID} ./backend"
                }
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying Application...'
                // 使用 Docker Compose 部署
                bat 'docker-compose up -d'
            }
        }
    }
    
    post {
        always {
            echo 'Pipeline finished.'
        }
    }
}