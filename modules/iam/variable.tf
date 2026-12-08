variable "aws_dynamodb_table_arn" {
    description = "The ARN of the DynamoDB table"
    type        = string
}

variable "s3_bucket_arn" {
    description = "The ARN of the S3 bucket"
    type        = string
}

variable "aws_region" {
    description = "The AWS region"
    type        = string
    default       = "eu-west-2"   
}

variable "aws_account_id" {
    description = "The AWS account ID"
    type        = string
    default     = "913513914993"
}