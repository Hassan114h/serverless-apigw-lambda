provider "aws" {
  region                      = "us-east-1"
  access_key = "test"
  secret_key = "test"


  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style =           true

  endpoints {
    s3           = "http://s3.localhost.localstack.cloud:4566"
    apigatewayv2   = "http://localhost:4566"
    lambda       = "http://localhost:4566"
    dynamodb     = "http://localhost:4566"
    iam          = "http://localhost:4566"
    eventbridge  = "http://localhost:4566"
    cloudwatch   = "http://localhost:4566"

  }
}
# terraform {
#  backend "s3" {
#     bucket         = "s3-state-bucket-serverless-apigw-lambda"
#     key            = "local/terraform.tfstate"
#     region         = "us-east-1"
#     profile = "localstack"
#     endpoint= "http://s3.localhost.localstack.cloud:4566"
#    }
#  }