variable "repository_name" {
  description = "Name of the ECR repository"
  type        = string
}

variable "image_scan_on_push" {
  description = "Enable image scanning on push"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags for ECR repository"
  type        = map(string)
  default     = {}
}
