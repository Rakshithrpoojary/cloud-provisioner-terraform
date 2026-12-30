
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
    }

    parameters {
        string(
            name: 'CONFIG_PATH',
            defaultValue: 'configurations/826288092166/ap-south-1/cloud-provisioner-test',
            description: 'Path to the EKS Terraform configuration'
        )

        string(
            name: 'TARGET_COMMIT',
            defaultValue: '38b308043314b4dc57627061fdc56db53ae39565',
            description: 'Exact Git commit SHA to deploy'
        )

        string(
            name: 'REQUEST_ID',
            defaultValue: 'manual-test',
            description: 'Cloud Provisioner request ID'
        )
    }

    environment {
        TF_IN_AUTOMATION = 'true'
        CHECKPOINT_DISABLE = 'true'
    }

    stages {
        stage('Checkout') {
            steps {
                script {
                    if (!params.CONFIG_PATH.startsWith('configurations/') ||
                        params.CONFIG_PATH.contains('..')) {
                        error('Invalid CONFIG_PATH')
                    }

                    if (!(params.TARGET_COMMIT ==~ /[0-9a-fA-F]{40}/)) {
                        error('TARGET_COMMIT must be a 40-character Git SHA')
                    }
                }

                checkout([
                    $class: 'GitSCM',
                    branches: [[name: params.TARGET_COMMIT]],
                    userRemoteConfigs: [[
                        url: 'https://github.com/Rakshithrpoojary/cloud-provisioner-terraform.git',
                        credentialsId: 'cloud-provisioner-github'
                    ]]
                ])

                sh 'git rev-parse HEAD'
            }
        }

        stage('Terraform Init') {
            steps {
                dir(params.CONFIG_PATH) {
                    sh 'terraform init -input=false'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir(params.CONFIG_PATH) {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir(params.CONFIG_PATH) {
                    sh 'terraform plan -input=false -out=tfplan'
                }
            }
        }

        stage('Display Plan') {
 	   steps {
      		  dir(params.CONFIG_PATH) {
           		 sh '''
              		  terraform show -no-color tfplan
              		  terraform show -json tfplan > tfplan.json
           		 '''
       			 }
  		  }
	}
	stage('Archive Terraform Plan') {
    	   steps {
        	dir(params.CONFIG_PATH) {
            		archiveArtifacts(
               		 artifacts: 'tfplan.json',
                	fingerprint: true,
                	onlyIfSuccessful: false
           		 )
       		 }
   	    }
	}
        stage('Approval') {
            steps {
                input(
                    message: 'Review the Terraform plan in the build console. Approve to create or modify AWS resources.',
                    ok: 'Approve and Apply'
                )
            }
        }

        stage('Terraform Apply') {
            steps {
                dir(params.CONFIG_PATH) {
                    sh 'terraform apply -input=false tfplan'
                }
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline completed successfully.'
        }

        failure {
            echo 'Terraform pipeline failed. Check the build console.'
        }

        aborted {
            echo 'Terraform pipeline was aborted.'
        }
    }
}

