
pipeline {
    agent any

    environment {
        REGISTRY = "localhost:5000"
        IMAGE_NAME = "student-demo-app"
    }

    stages {

        stage('1. Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('2. Application Build & Test') {
            steps {
                echo "Verifying Python syntax..."

                bat '''
                    where py >nul 2>&1
                    if %errorlevel% equ 0 (
                        py -3 -m py_compile app.py
                    ) else (
                        python -m py_compile app.py
                    )
                '''

                echo "Python syntax verified successfully!"
            }
        }

        stage('3. Build & Tag Docker Image') {
            steps {
                echo "Building Docker image..."

                bat '''
                    set "DOCKER="

                    where docker >nul 2>&1
                    if %errorlevel% equ 0 set "DOCKER=docker"

                    if not defined DOCKER if exist "%ProgramFiles%\\Docker\\Docker\\resources\\bin\\docker.exe" set "DOCKER=%ProgramFiles%\\Docker\\Docker\\resources\\bin\\docker.exe"

                    if not defined DOCKER if exist "%LOCALAPPDATA%\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" set "DOCKER=%LOCALAPPDATA%\\Programs\\DockerDesktop\\resources\\bin\\docker.exe"

                    if not defined DOCKER (
                        echo ERROR: Docker executable not found
                        exit /b 1
                    )

                    "%DOCKER%" version
                    if errorlevel 1 exit /b 1

                    "%DOCKER%" build -t %REGISTRY%/%IMAGE_NAME%:%BUILD_NUMBER% -t %REGISTRY%/%IMAGE_NAME%:latest .
                '''
            }
        }

        stage('4. Push Image to Registry') {
            steps {
                echo "Pushing Docker image..."

                bat '''
                    set "DOCKER="

                    where docker >nul 2>&1
                    if %errorlevel% equ 0 set "DOCKER=docker"

                    if not defined DOCKER if exist "%ProgramFiles%\\Docker\\Docker\\resources\\bin\\docker.exe" set "DOCKER=%ProgramFiles%\\Docker\\Docker\\resources\\bin\\docker.exe"

                    if not defined DOCKER if exist "%LOCALAPPDATA%\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" set "DOCKER=%LOCALAPPDATA%\\Programs\\DockerDesktop\\resources\\bin\\docker.exe"

                    if not defined DOCKER (
                        echo ERROR: Docker executable not found
                        exit /b 1
                    )

                    "%DOCKER%" push %REGISTRY%/%IMAGE_NAME%:%BUILD_NUMBER%
                    if errorlevel 1 exit /b 1

                    "%DOCKER%" push %REGISTRY%/%IMAGE_NAME%:latest
                '''
            }
        }
    }

    post {
        success {
            echo "Pipeline succeeded! Docker image pushed successfully."
        }

        failure {
            echo "Pipeline failed. Check the console output."
        }
    }
}
