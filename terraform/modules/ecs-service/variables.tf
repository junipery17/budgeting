variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "aws_region" {
  description = "AWS region (used for the awslogs driver)"
  type        = string
}

variable "name" {
  description = "Name of the service, task family, and container"
  type        = string
}

variable "cluster_arn" {
  description = "ARN of the ECS cluster to run the service in"
  type        = string
}

variable "image" {
  description = "Container image to run (e.g. <ecr-url>:latest)"
  type        = string
}

variable "container_port" {
  description = "Port the container listens on"
  type        = number
  default     = 8000
}

variable "cpu" {
  description = "Fargate task CPU units (256 = 0.25 vCPU)"
  type        = number
  default     = 256
}

variable "memory" {
  description = "Fargate task memory in MiB"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Number of tasks to run"
  type        = number
  default     = 1
}

variable "vpc_id" {
  description = "VPC the service runs in"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the tasks"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Security group of the ALB allowed to reach the container port"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group the service registers tasks with"
  type        = string
}

variable "log_group_name" {
  description = "CloudWatch log group for container logs"
  type        = string
}

variable "environment_variables" {
  description = "Environment variables to set on the container"
  type        = map(string)
  default     = {}
}
