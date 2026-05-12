resource "aws_lambda_function" "this" {
  function_name    = var.function_name
  runtime          = "nodejs18.x"
  handler          = var.handler
  role             = var.role_arn
  filename         = var.filename
  source_code_hash = var.source_code_hash

  environment {
    variables = var.environment_variables
  }
}

output "function_name" {
  value = aws_lambda_function.this.function_name
}

output "invoke_arn" {
  value = aws_lambda_function.this.invoke_arn
}
