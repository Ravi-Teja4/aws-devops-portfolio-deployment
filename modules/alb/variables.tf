variable "vpc_id" {
  description = "VPC ID for ALB"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for ALB"
  type        = list(string)
}

variable "instance_count" {
  description = "Number of EC2 instances to attach to ALB"
  type        = number
  
}
variable "instance_ids" {
  description = "List of EC2 instance IDs to attach to ALB target group"
  type        = list(string)
}
