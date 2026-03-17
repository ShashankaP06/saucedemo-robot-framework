// SauceDemo Robot Framework - Jenkins Pipeline
// Runs E2E tests and publishes report.html

pipeline {
    agent any
    tools {
        python 'Python3'
    }
    environment {
        ROBOT_BASE_URL = 'https://www.saucedemo.com'
    }
    options {
        timeout(time: 30, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }
    stages {
        stage('Setup') {
            steps {
                script {
                    if (isUnix()) {
                        sh 'python3 -m venv venv'
                        sh 'venv/bin/pip install -r requirements.txt'
                    } else {
                        bat 'python -m venv venv'
                        bat 'venv\\Scripts\\pip install -r requirements.txt'
                    }
                }
            }
        }
        stage('Run Tests') {
            steps {
                script {
                    if (isUnix()) {
                        sh 'venv/bin/robot --outputdir reports --variable HEADLESS:True --loglevel INFO tests/'
                    } else {
                        bat 'venv\\Scripts\\robot --outputdir reports --variable HEADLESS:True --loglevel INFO tests/'
                    }
                }
            }
        }
    }
    post {
        always {
            publishHTML([
                reportDir: 'reports',
                reportFiles: 'report.html',
                reportName: 'Robot Framework Report'
            ])
            archiveArtifacts artifacts: 'reports/**', allowEmptyArchive: true
        }
    }
}
