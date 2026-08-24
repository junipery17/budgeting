variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "domain_name" {
  description = "Apex domain for the hosted zone and ACM certificate (e.g. example.com)"
  type        = string
}

variable "subject_alternative_names" {
  description = "Additional domains to include on the ACM certificate (e.g. [\"*.example.com\"])"
  type        = list(string)
  default     = []
}
