output "aws_dynamodb_table_arn" {
  description = "The ARN of the DynamoDB table"
  value       = aws_dynamodb_table.users.arn
}

output "s3_bucket_arn" {
  value = aws_s3_bucket.event2131-tf-bucket.arn
}