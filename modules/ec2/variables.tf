variable "vpc_id" {
  description = "VPC ID where EC2 instances will be launched"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs to launch EC2 instances"
  type        = list(string)
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-0360c520857e3138f"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "SSH key name for EC2 access"
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 2
}

variable "alb_sg_id" {
  description = "Security Group ID of the ALB for EC2 ingress"
  type        = string
}

variable "alb_target_group_arn" {
  description = "ARN of ALB target group to register EC2 instances"
  type        = string
}
