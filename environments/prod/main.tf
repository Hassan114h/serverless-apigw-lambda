module "iam" {
  source = "../../modules/iam"
  s3_bucket_arn = module.ddb_s3.s3_bucket_arn
  aws_dynamodb_table_arn = module.ddb_s3.aws_dynamodb_table_arn
}


module "lambda" {
  source = "../../modules/lambda"
  lambda_ddb_execution_arn = module.iam.lambda_ddb_execution_arn
  lambda_s3_execution_arn = module.iam.lambda_s3_execution_arn
  environment = "Prod"
}

module "apigw" {
  source = "../../modules/apigw"
  lambda_ddb_function_name = module.lambda.lambda_ddb_function_name
  lambda_ddb_function_arn = module.lambda.lambda_ddb_function_arn
}

module "eventbridge" {
  source = "../../modules/eventbridge"
  lambda_s3_function = module.lambda.lambda_s3_function_arn
  lambda_s3_function_name = module.lambda.lambda_s3_function_name
}

module "ddb_s3" {
  source = "../../modules/ddb_s3"
}

module "cloudwatch" {
  source = "../../modules/cloudwatch"
  lambda_ddb_function_name = module.lambda.lambda_ddb_function_name
  lambda_s3_function_name = module.lambda.lambda_s3_function_name
}
 