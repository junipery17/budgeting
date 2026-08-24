variable "environment" {
  description = "Environment name (for tagging)"
  type        = string
}

variable "name" {
  description = "Name of the ECR repository"
  type        = string
}

variable "image_tag_mutability" {
  description = "Whether image tags can be overwritten (MUTABLE or IMMUTABLE)"
  type        = string
  default     = "MUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "image_tag_mutability must be MUTABLE or IMMUTABLE."
  }
}

variable "scan_on_push" {
  description = "Whether to scan images on push"
  type        = bool
  default     = true
}

variable "force_delete" {
  description = "Whether terraform may destroy the repo while it still contains images"
  type        = bool
  default     = false
}

variable "keep_last_images" {
  description = "Expire all but this many most-recent images (null disables the lifecycle policy)"
  type        = number
  default     = 20
}
