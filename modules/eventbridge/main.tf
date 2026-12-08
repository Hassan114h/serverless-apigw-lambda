resource "aws_cloudwatch_event_rule" "rule" {
  name        = "event-rule"
  description = "Capture each table entry in DynamoDB"

  event_pattern = jsonencode({
    source = [
      "customer.service"
    ]
    detail-type = [
      "item.created"
    ]
  })
}
resource "aws_cloudwatch_event_target" "target" {
  rule      = aws_cloudwatch_event_rule.rule.name
  arn       = var.lambda_s3_function
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowEventBridgeInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_s3_function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.rule.arn
}