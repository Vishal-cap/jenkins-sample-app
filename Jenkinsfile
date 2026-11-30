pipeline {
    agent any
    triggers {
    pollSCM('H/2 * * * *')
}

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Source code checked out from GitHub.'
                sh 'git log -1 --oneline'
            }
        }

        stage('Validate') {
            steps {
                sh '''
                    test -f index.html
                    test -f test.sh
                    echo "Required project files are present."
                '''
            }
        }

        stage('Test') {
            steps {
                sh '''
                    chmod +x test.sh
                    ./test.sh
                '''
            }
        }

        stage('Build') {
            steps {
                sh '''
                    rm -rf build
                    mkdir -p build
                    cp index.html build/
                    echo "Build artifact prepared in build directory."
                '''
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    DEPLOY_DIR="$JENKINS_HOME/deployments/sample-app"
                    mkdir -p "$DEPLOY_DIR"
                    rm -rf "$DEPLOY_DIR"/*
                    cp -r build/* "$DEPLOY_DIR"/
                    echo "Application deployed to $DEPLOY_DIR"
                '''
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully.'
        }

        failure {
            echo 'Pipeline failed. Check the failed stage and Console Output.'
        }

        always {
            echo "Completed build ${BUILD_NUMBER} for ${JOB_NAME}."
        }
    }
}
