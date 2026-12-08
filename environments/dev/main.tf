# IAM role for Lambda execution
# data "aws_iam_policy_document" "assume_role" {
#   statement {
#     effect = "Allow"

#     principals {
#       type        = "Service"
#       identifiers = ["lambda.amazonaws.com"]
#     }

#     actions = ["sts:AssumeRole"]
#   }
# }

# resource "aws_iam_role" "lambda1_execution_role" {
#   name               = "lambda1_execution_role"
#   assume_role_policy = data.aws_iam_policy_document.assume_role.json 
# }

# resource "aws_iam_role_policy_attachment" "lambda_dynamodb" {
#   role       = aws_iam_role.lambda1_execution_role.name
#   policy_arn = aws_iam_policy.lambda_dynamodb_access.arn
# }
# resource "aws_iam_role_policy_attachment" "dynamodb_lambda_logs" {
#   role       = aws_iam_role.lambda1_execution_role.name
#   policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
# }

# resource "aws_iam_policy" "lambda_dynamodb_access" {
#   name = "lambda-dynamodb-access"

#   policy = jsonencode({
#     Version = "2012-10-17"

#     Statement = [
#       {
#         Effect = "Allow"

#         Action = [
#           "dynamodb:PutItem",
#           "dynamodb:GetItem"
#         ]

#         Resource = [
#           aws_dynamodb_table.users.arn
#         ]
#       }
#     ]
#   })
# }
# Package the Lambda function code
# data "archive_file" "lambda_ddb" {
#   type        = "zip"
#   source_file = "${path.module}/lambda_ddb.py"
#   output_path = "lambda_function_src.zip"
# }

# # Lambda function 1
# resource "aws_lambda_function" "lambda_ddb_function" {
#   filename      = "lambda_function_src.zip"
#   function_name = "lambda_ddb_function"
#   role          = aws_iam_role.lambda1_execution_role.arn
#   handler       = "lambda_ddb.lambda_handler"
#   # code_sha256   = data.archive_file.lambda_ddb.output_base64sha256

#   runtime = "python3.13"

#   tags = {
#     Environment = "Dev"
#   }
# }

# resource "aws_dynamodb_table" "users" {
#   name         = "Order_Table"
#   billing_mode = "PAY_PER_REQUEST"
#   hash_key     = "CustomerID"

#   attribute {
#     name = "CustomerID"
#     type = "N"
#   }
# }

# resource "aws_iam_role" "lambda2_execution_role" {
#   name               = "lambda2_execution_role"
#   assume_role_policy = data.aws_iam_policy_document.assume_role.json 
# }

# resource "aws_iam_role_policy_attachment" "lambda2" {
#   role       = aws_iam_role.lambda2_execution_role.name
#   policy_arn = aws_iam_policy.lambda_s3_access.arn
# }

# resource "aws_iam_role_policy_attachment" "lambda2_logs" {
#   role       = aws_iam_role.lambda2_execution_role.name
#   policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
# }

# resource "aws_iam_policy" "lambda_s3_access" {
#   name        = "lambda-s3-access"
#   description = "Allow Lambda to read from source and write to destination S3 buckets"

#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Sid    = "ReadSourceBucket"
#         Effect = "Allow"
#         Action = [
#           "s3:GetObject",
#           "s3:ListBucket",
#         ]
#         Resource = [
#           aws_s3_bucket.event2131-tf-bucket.arn,
#           "${aws_s3_bucket.event2131-tf-bucket.arn}/*"
#         ]
      
#       },
#       {
#         Sid    = "WriteDestBucket"
#         Effect = "Allow"
#         Action = [
#           "s3:PutObject",
#           "s3:PutObjectAcl",
#         ]    
#         Resource = [
#           aws_s3_bucket.event2131-tf-bucket.arn,
#           "${aws_s3_bucket.event2131-tf-bucket.arn}/*"
#         ]   
#       }
#     ]
#   })
# }

# Package the Lambda function code
# data "archive_file" "lambda2_s3" {
#   type        = "zip"
#   source_file = "${path.module}/lambda2_s3.py"
#   output_path = "lambda_function_src.zip"
# }

# # Lambda function 2
# resource "aws_lambda_function" "lambda2_s3_function" {
#   filename      = "lambda_function_src.zip"
#   function_name = "lambda2_s3_function"
#   role          = aws_iam_role.lambda2_execution_role.arn
#   handler       = "lambda2_s3.lambda_handler"
#   # code_sha256   = data.archive_file.lambda2_s3.output_base64sha256

#   runtime = "python3.13"

#   tags = {
#     Environment = "Dev"
#   }
# }


# resource "aws_s3_bucket" "event2131-tf-bucket" {
#   bucket = "event2131-tf-bucket"

#   tags = {
#     Name        = "Event bucket"
#     Environment = "Dev"
#   }
# }


# resource "aws_apigatewayv2_api" "api" {
#   name          = "api-http-dev"
#   protocol_type = "HTTP"
#   target        = aws_lambda_function.lambda_ddb_function.arn
#   route_key     = "POST /insertDB"
# }

# resource "aws_lambda_permission" "api_gw" {
#   statement_id  = "AllowExecutionFromAPIGateway"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.lambda_ddb_function.function_name
#   principal     = "apigateway.amazonaws.com"
#   source_arn = aws_lambda_function.lambda_ddb_function.arn
# }

# resource "aws_lambda_permission" "allow_eventbridge" {
#   statement_id  = "AllowEventBridgeInvoke"
#   action        = "lambda:InvokeFunction"
#   function_name = aws_lambda_function.lambda2_s3_function.function_name
#   principal     = "events.amazonaws.com"
#   source_arn    = aws_cloudwatch_event_rule.rule.arn
# }

# resource "aws_cloudwatch_event_rule" "rule" {
#   name        = "event-rule"
#   description = "Capture each table entry in DynamoDB"

#   event_pattern = jsonencode({
#     source = [
#       "customer.service"
#     ]
#     detail-type = [
#       "item.created"
#     ]
#   })
# }
# resource "aws_cloudwatch_event_target" "target" {
#   rule      = aws_cloudwatch_event_rule.rule.name
#   arn       = aws_lambda_function.lambda2_s3_function.arn
# }


###########################################################

module "iam" {
  source = "../../modules/iam"
  s3_bucket_arn = module.ddb_s3.s3_bucket_arn
  aws_dynamodb_table_arn = module.ddb_s3.aws_dynamodb_table_arn
}


module "lambda" {
  source = "../../modules/lambda"
  lambda_ddb_execution_arn = module.iam.lambda_ddb_execution_arn
  lambda_s3_execution_arn = module.iam.lambda_s3_execution_arn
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