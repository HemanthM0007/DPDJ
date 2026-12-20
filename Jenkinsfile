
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
                echo "Compiling Java application..."

                bat 'javac Main.java'

                echo "Running Java application..."

                bat 'java Main'

                echo "Java compilation and execution successful!"
            }
        }

      stage('3. Build & Tag Docker Image') {
    steps {
        echo "Building Docker image..."

        bat '''
            "C:\\Users\\user\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" version
            if errorlevel 1 exit /b 1

            "C:\\Users\\user\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" build -t %REGISTRY%/%IMAGE_NAME%:%BUILD_NUMBER% -t %REGISTRY%/%IMAGE_NAME%:latest .
        '''
    }
}

       stage('4. Push Image to Registry') {
    steps {
        echo "Pushing Docker image..."

        bat '''
            "C:\\Users\\user\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" push %REGISTRY%/%IMAGE_NAME%:%BUILD_NUMBER%
            if errorlevel 1 exit /b 1

            "C:\\Users\\user\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\docker.exe" push %REGISTRY%/%IMAGE_NAME%:latest
        '''
    }
}
    }

    post {
        success {
            echo "Pipeline succeeded! Java Docker image pushed successfully."
        }

        failure {
            echo "Pipeline failed. Check the console output."
        }
    }
}
