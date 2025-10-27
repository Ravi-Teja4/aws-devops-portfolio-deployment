variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of 2 public subnet CIDR blocks"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of 2 availability zones for public subnets"
  type        = list(string)
}
