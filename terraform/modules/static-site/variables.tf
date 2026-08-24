variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "S3 bucket name (must be globally unique); also used to name the distribution and OAC"
  type        = string
}

variable "domain_name" {
  description = "Custom domain for the distribution. Null serves from the default *.cloudfront.net domain."
  type        = string
  default     = null
}

variable "certificate_arn" {
  description = "ACM certificate ARN covering domain_name. Must be in us-east-1 (CloudFront requirement). Required when domain_name is set."
  type        = string
  default     = null
}

variable "zone_id" {
  description = "Route53 hosted zone ID for the alias record. Null skips creating the record."
  type        = string
  default     = null
}
