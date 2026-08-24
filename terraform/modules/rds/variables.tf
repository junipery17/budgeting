variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name prefix for the DB identifier, subnet group, and security group"
  type        = string
}

variable "vpc_id" {
  description = "VPC the RDS instance lives in"
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs for the DB subnet group (at least two AZs)"
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) >= 2
    error_message = "subnet_ids must contain at least two subnets in different availability zones."
  }
}

variable "engine_version" {
  description = "Postgres major version"
  type        = string
  default     = "17"
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  description = "Allocated storage in GiB"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Name of the initial database to create"
  type        = string
}

variable "username" {
  description = "Master username"
  type        = string
}

variable "allowed_cidr_blocks" {
  description = "CIDR blocks allowed to reach the DB port"
  type        = list(string)
  default     = []
}

variable "allowed_security_group_ids" {
  description = "Security group IDs allowed to reach the DB port"
  type        = list(string)
  default     = []
}

variable "multi_az" {
  description = "Run a Multi-AZ deployment for HA"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Number of days to retain automated backups (0 disables them)"
  type        = number
  default     = 7
}

variable "deletion_protection" {
  description = "Prevent the DB instance from being destroyed via the AWS API"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Skip the final snapshot when destroying the instance"
  type        = bool
  default     = false
}
