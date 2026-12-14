variable "lambda_ddb_execution_arn" {
    description = "The ARN of Lambda1 execution role"
    type        = string
}

variable "lambda_s3_execution_arn" {
    description = "The ARN of Lambda2 execution role"
    type        = string
}

variable "environment" {
  description = "The environment in which resources are deployed"
  type        = string
}