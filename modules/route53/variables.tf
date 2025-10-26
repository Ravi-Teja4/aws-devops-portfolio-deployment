variable "domain_name" {
  description = "The domain name for Route53 zone and record"
  type        = string
}

variable "alb_dns_name" {
  description = "DNS name of the ALB"
  type        = string
}

variable "alb_zone_id" {
  description = "Zone ID of the ALB"
  type        = string
}

variable "hosted_zone_id" {
  description = "Hosted zone ID (if using existing zone)"
  type        = string
  default     = ""
}
