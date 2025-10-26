variable "domain_name" {
  description = "Domain name for the certificate (e.g., example.com)"
  type        = string
}

variable "validation_method" {
  description = "Validation method for ACM"
  type        = string
  default     = "DNS"
}

variable "route53_zone_id" {
  description = "Route53 Hosted Zone ID for DNS validation"
  type        = string
}
variable "alb_arn" {}
variable "alb_target_group_arn" {}
