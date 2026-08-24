variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "main"
}

variable "roles" {
  description = "Map of role name to config. The key is used as the IAM role name."
  type = map(object({
    repository        = string
    policy_definition = string
  }))
}
