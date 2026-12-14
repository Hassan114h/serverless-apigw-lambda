data "archive_file" "lambda_ddb" {
  type        = "zip"
  source_file = "${path.module}/../../src/lambda_ddb/lambda_ddb.py"
  output_path = "${path.module}/../../build/lambda_ddb.zip"
}

# Lambda function 1
resource "aws_lambda_function" "lambda_ddb_function" {
  filename      = "${path.module}/../../build/lambda_ddb.zip"
  function_name = "lambda_ddb_function"
  role          = var.lambda_ddb_execution_arn
  handler       = "lambda_ddb.lambda_handler"
  source_code_hash   = data.archive_file.lambda_ddb.output_base64sha256

  runtime = "python3.13"

  tags = {
    Environment = var.environment
  }
}

data "archive_file" "lambda2_s3" {
  type        = "zip"
  source_file = "${path.module}/../../src/lambda_s3/lambda_s3.py"
  output_path = "${path.module}/../../build/lambda_s3.zip"
}

# Lambda function 2
resource "aws_lambda_function" "lambda_s3_function" {
  filename      = "${path.module}/../../build/lambda_s3.zip"
  function_name = "lambda_s3_function"
  role          = var.lambda_s3_execution_arn
  handler       = "lambda_s3.lambda_handler"
  source_code_hash   = data.archive_file.lambda2_s3.output_base64sha256

  runtime = "python3.13"

  tags = {
    Environment = var.environment
  }
}
