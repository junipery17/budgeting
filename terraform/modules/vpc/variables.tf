variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnets" {
  description = "Map of availability zone ID to subnet CIDRs. Public subnets host the ALB and NAT gateways; private subnets host ECS tasks."
  type = map(object({
    public  = string
    private = string
  }))
}

variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "main"
}
