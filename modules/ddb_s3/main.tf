resource "aws_dynamodb_table" "users" {
  name         = "Order_Table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "CustomerID"

  attribute {
    name = "CustomerID"
    type = "N"
  }
}

resource "aws_s3_bucket" "event2131-tf-bucket" {
  bucket = "event2131-tf-bucket"

  tags = {
    Name   = "Event bucket"
  }
}