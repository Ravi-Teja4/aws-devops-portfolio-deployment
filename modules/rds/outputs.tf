// filepath: modules/rds/outputs.tf
output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.app_db.endpoint
}

output "rds_port" {
  description = "RDS port"
  value       = aws_db_instance.app_db.port
}

output "rds_security_group_id" {
  description = "RDS security group ID"
  value       = aws_security_group.rds_sg.id
}

output "instance_id" {
  description = "RDS instance ID"
  value       = aws_db_instance.app_db.id
}