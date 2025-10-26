variable "public_subnet_ids" {
  description = "Public subnet IDs to launch EC2 instances"
  type        = list(string)
}

variable "alb_target_group_arn" {
  description = "ARN of ALB target group to register EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 default in us-west-1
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

variable "alb_sg_id" {
  description = "Security Group ID of the ALB for EC2 ingress"
  type        = string
}
variable "vpc_id" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

