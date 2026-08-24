variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name of the ECS cluster"
  type        = string
}

variable "container_insights" {
  description = "Whether to enable CloudWatch Container Insights on the cluster"
  type        = bool
  default     = false
}

variable "default_capacity_provider" {
  description = "Default capacity provider for services in the cluster"
  type        = string
  default     = "FARGATE"

  validation {
    condition     = contains(["FARGATE", "FARGATE_SPOT"], var.default_capacity_provider)
    error_message = "default_capacity_provider must be FARGATE or FARGATE_SPOT."
  }
}

variable "log_retention_days" {
  description = "Retention in days for the cluster's CloudWatch log group"
  type        = number
  default     = 30
}
