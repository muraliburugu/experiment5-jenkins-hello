pipeline {
  agent any
  tools { maven 'Maven-3.8' } // ensure a Maven tool is configured in Jenkins global tools
  stages {
    stage('Checkout') {
      steps {
        checkout scm
      }
    }
    stage('Build') {
      steps {
        sh 'mvn -B clean package'
      }
      post {
        success {
          archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
        }
      }
    }
    stage('Unit Tests') {
      steps {
        junit 'target/surefire-reports/*.xml'
      }
    }
    stage('Build Docker Image (optional)') {
      when { expression { fileExists('Dockerfile') } }
      steps {
        sh "docker build -t experiment5-jenkins-hello:${env.BUILD_NUMBER} ."
      }
    }
    stage('Deploy (simulated)') {
      steps {
        sh './deploy.sh ${BUILD_NUMBER}'
      }
    }
  }
  post {
    always {
      echo "Build finished: ${currentBuild.currentResult}"
    }
  }
}