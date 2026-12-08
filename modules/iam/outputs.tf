output "lambda_ddb_execution_arn" {
  description = "The ARN of Lambda1 execution role"
  value = aws_iam_role.lambda_ddb_execution_role.arn
}

output "lambda_s3_execution_arn" {
  description = "The ARN of Lambda2 execution role"
  value = aws_iam_role.lambda_s3_execution_role.arn
}