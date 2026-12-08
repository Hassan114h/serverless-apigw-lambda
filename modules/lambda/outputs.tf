output "lambda_s3_function_arn" {
  description = "The ARN of Lambda2 function"
  value = aws_lambda_function.lambda_s3_function.arn
}

output "lambda_s3_function_name" {
  description = "The name of Lambda2 function"
  value = aws_lambda_function.lambda_s3_function.function_name
} 

output "lambda_ddb_function_name" {
  description = "The name of Lambda1 function"
  value = aws_lambda_function.lambda_ddb_function.function_name
}

output "lambda_ddb_function_arn" {
  description = "The ARN of Lambda1 function"
  value = aws_lambda_function.lambda_ddb_function.arn
}