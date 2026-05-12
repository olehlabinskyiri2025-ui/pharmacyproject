variable "function_name" {
  type        = string
  description = "Name of the lambda function"
}

variable "handler" {
  type        = string
  description = "Handler for the lambda function"
}

variable "role_arn" {
  type        = string
  description = "IAM Role ARN for the lambda execution"
}

variable "filename" {
  type        = string
  description = "Path to the zipped code"
}

variable "source_code_hash" {
  type        = string
  description = "Hash of the source code to trigger updates"
}

variable "environment_variables" {
  type        = map(string)
  description = "Environment variables for the lambda"
  default     = {}
}
