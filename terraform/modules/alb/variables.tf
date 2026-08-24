variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name prefix for the ALB, target group, and security group"
  type        = string
}

variable "vpc_id" {
  description = "VPC to create the ALB in"
  type        = string
}

variable "subnet_ids" {
  description = "Public subnet IDs for the ALB (at least two AZs)"
  type        = list(string)
}

variable "certificate_arn" {
  description = "ACM certificate ARN for the HTTPS listener"
  type        = string
}

variable "zone_id" {
  description = "Route53 hosted zone ID for the alias record"
  type        = string
}

variable "domain_name" {
  description = "Domain name to point at the ALB (must be within the hosted zone)"
  type        = string
}

variable "target_port" {
  description = "Port the target group forwards traffic to on ECS tasks"
  type        = number
  default     = 8000
}

variable "health_check_path" {
  description = "HTTP path used by the target group health check"
  type        = string
  default     = "/"
}
