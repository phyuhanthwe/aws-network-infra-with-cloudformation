aws cloudformation create-stack --stack-name cf-custom-vpc --template-body file://sg-vpc.yaml --profile master-console-admin

aws cloudformation describe-stack-events --stack-name cf-custom-vpc --profile master-console-admin

aws cloudformation update-stack --stack-name cf-custom-vpc --template-body file://sg-vpc.yaml --profile master-console-admin

aws cloudformation delete-stack --stack-name cf-custom-vpc --profile master-console-admin
