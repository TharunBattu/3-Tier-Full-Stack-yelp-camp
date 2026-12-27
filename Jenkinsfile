pipeline {
    agent any;
    environment {
        scannerHome = tool 'SonarScanner'
    }
    
    stages {
        stage ('code') {
            steps {
                git branch:'main', url:'https://github.com/TharunBattu/3-Tier-Full-Stack-yelp-camp.git'
            }
        }
        
        stage ('dependencies'){
            steps {
                sh 'npm install'
            }
        }
        
        stage ('build'){
            steps {
                sh 'npm run build --if-present'
            }
        }
        
        stage ('test'){
            steps {
                sh 'npm test'
            }
        }
        
        stage ('CQA'){
            steps {
                withSonarQubeEnv('my-sonar') {
                  sh "${scannerHome}/bin/sonar-scanner -Dsonar.projectKey=myProject"
                }
            }
        }
        
        stage ('QG') {
            steps {
                waitForQualityGate abortPipeline:true, credentialsId: 'sonar'
            }
        }
        
        stage ('deploy') {
            steps {
                withCredentials([
                    string(credentialsId: 'mapbox', variable: 'MAPBOX_TOKEN'),
                    string(credentialsId: 'claudinary_name', variable: 'CLOUDINARY_CLOUD_NAME'), 
                    string(credentialsId: 'claudinarykey', variable: 'CLOUDINARY_KEY'), 
                    string(credentialsId: 'claudinarysecret', variable: 'CLOUDINARY_SECRET'), 
                    string(credentialsId: 'DB_URL', variable: 'DB_URL')]) 
                    {
                    sh 'docker compose up -d --build'
                }
            }
        }
    }
}
