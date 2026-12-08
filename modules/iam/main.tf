data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_ddb_execution_role" {
  name               = "lambda_ddb_execution_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json 
}

resource "aws_iam_role_policy_attachment" "lambda_dynamodb" {
  role       = aws_iam_role.lambda_ddb_execution_role.name
  policy_arn = aws_iam_policy.lambda_dynamodb_access.arn
}
resource "aws_iam_role_policy_attachment" "dynamodb_lambda_logs" {
  role       = aws_iam_role.lambda_ddb_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_policy" "lambda_dynamodb_access" {
  name = "lambda-dynamodb-access"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "dynamodb:PutItem",
          "dynamodb:GetItem"
        ]
        Resource = [
          var.aws_dynamodb_table_arn
        ]

      },
      {
        Effect = "Allow"
        Action = [
          "events:PutEvents"
        ]
        Resource = [
          "arn:aws:events:${var.aws_region}:${var.aws_account_id}:event-bus/default"
        ]
      }
    ]
  })
}

resource "aws_iam_role" "lambda_s3_execution_role" {
  name               = "lambda_s3_execution_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json 
}

resource "aws_iam_role_policy_attachment" "lambda_s3" {
  role       = aws_iam_role.lambda_s3_execution_role.name
  policy_arn = aws_iam_policy.lambda_s3_access.arn
}

resource "aws_iam_role_policy_attachment" "lambda_s3_logs" {
  role       = aws_iam_role.lambda_s3_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_policy" "lambda_s3_access" {
  name        = "lambda-s3-access"
  description = "Allow Lambda to read from source and write to destination S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ReadSourceBucket"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
        ]
        Resource = [
          var.s3_bucket_arn,
          "${var.s3_bucket_arn}/*"
        ]
      
      },
      {
        Sid    = "WriteDestBucket"
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:PutObjectAcl",
        ]    
        Resource = [
          var.s3_bucket_arn,
          "${var.s3_bucket_arn}/*"
        ]   
      }
    ]
  })
}