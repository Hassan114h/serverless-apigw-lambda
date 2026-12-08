resource "aws_apigatewayv2_api" "api" {
  name          = "api-http"
  protocol_type = "HTTP"
  target        = var.lambda_ddb_function_arn
  route_key     = "POST /insertDB"
}

resource "aws_lambda_permission" "api_gw" {
  statement_id  = "AllowExecutionFromAPIGateway"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_ddb_function_name
  principal     = "apigateway.amazonaws.com"
  source_arn = "${aws_apigatewayv2_api.api.execution_arn}/*"
}
