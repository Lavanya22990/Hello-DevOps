pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Setup') {
            steps {
                sh 'python3 -m pip install -r app/requirements.txt'
                sh 'python3 -m pip install pytest'
            }
        }

        stage('Test') {
            steps {
                sh 'python3 -m pytest -v'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t hello-app:jenkins-v1 .'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f hello-jenkins || true
                    docker run -d \
                      --name hello-jenkins \
                      -p 5004:5000 \
                      -e GREETING="Hello from Jenkins!" \
                      -v hello-jenkins-data:/data \
                      hello-app:jenkins-v1
                '''
            }
        }

        stage('Verify') {
            steps {
                sh 'curl --retry 10 --retry-delay 3 --retry-connrefused http://localhost:5004/health'
            }
        }
    }
}