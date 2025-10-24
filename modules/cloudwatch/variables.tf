variable "ec2_instance_ids" {
  description = "List of EC2 instance IDs to monitor"
  type        = list(string)
}

variable "rds_instance_id" {
  description = "RDS instance ID to monitor"
  type        = string
}

variable "cpu_threshold" {
  description = "CPU utilization threshold for alarm"
  type        = number
  default     = 80
}

variable "alarm_name_prefix" {
  description = "Prefix for CloudWatch alarm names"
  type        = string
  default     = "App-Alarm"
}
