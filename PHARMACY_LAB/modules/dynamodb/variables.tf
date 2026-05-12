variable "context" {
  type = any
  description = "Context for cloudposse/label naming"
  default = {}
}

variable "name" {
  type = string
  description = "Name override for the label"
  default = ""
}
