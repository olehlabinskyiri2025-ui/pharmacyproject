variable "context" {
  type = any
  description = "Context for cloudposse/label naming"
  default = {}
}

variable "name" {
  type        = string
  description = "Name for the IAM role"
  default     = "lambda-role"
}

variable "dynamodb_table_arns" {
  type        = list(string)
  description = "List of DynamoDB Table ARNs the Lambda needs access to"
  default     = []
}
