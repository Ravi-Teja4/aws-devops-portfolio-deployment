#variable "aws_region" {
  #description = "AWS region to deploy resources"
  #type        = string
  #default     = "us-east-1"
#}
#variable "vpc_cidr" {
  #description = "CIDR block for the VPC"
  #type        = string
  #default     = "10.0.0.0/16"
#}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}
#variable "alb_sg_id" {
 # description = "Security group ID of the ALB (so EC2 SG can allow ALB)"
  #type        = string
#}

#variable "public_subnet_ids" {
 #description = "Public subnet IDs to launch EC2 instances"
 #type        = list(string)
#}

#variable "alb_target_group_arn" {
  #description = "ARN of ALB target group to register EC2 instances"
  #type        = string
#}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-0360c520857e3138f" # change if region differs
}

variable "key_name" {
  description = "SSH key name for EC2 access"
  type        = string
  default     = ""
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 2
}
variable "hosted_zone_id" {
  description = "Route53 Hosted Zone ID for the domain (e.g. Z123456ABCDEFG)"
  type        = string
  default     = ""
}
