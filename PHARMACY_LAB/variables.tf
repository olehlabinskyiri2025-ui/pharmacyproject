variable "region" {
  type        = string
  description = "AWS region"
}

variable "namespace" {
  type        = string
  description = "Namespace for the lab project"
}

variable "stage" {
  type        = string
  description = "Stage for the lab project"
}

variable "name" {
  type        = string
  description = "Name for the lab project"
}

variable "alarm_email" {
  type        = string
  description = "Email address for CloudWatch alarms"
}

variable "billing_threshold" {
  type        = number
  description = "Threshold in USD for the billing alarm"
}
