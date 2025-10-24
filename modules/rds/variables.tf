variable "vpc_id" {
  description = "VPC ID where RDS will be deployed"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for RDS"
  type        = list(string)
}

variable "db_engine" {
  description = "RDS engine type"
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "MySQL version"
  type        = string
  default     = "8.0"
}

variable "db_instance_class" {
  description = "RDS instance type"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
  default     = "Admin12345"
}

variable "db_port" {
  description = "Database port"
  type        = number
  default     = 3306
}

variable "db_allocated_storage" {
  description = "RDS allocated storage in GB"
  type        = number
  default     = 20
}
