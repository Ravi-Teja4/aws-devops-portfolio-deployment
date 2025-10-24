output "ec2_cpu_alarm_names" {
  description = "Names of EC2 CPU alarms"
  value       = aws_cloudwatch_metric_alarm.ec2_cpu[*].alarm_name
}

output "rds_cpu_alarm_name" {
  description = "Name of RDS CPU alarm"
  value       = aws_cloudwatch_metric_alarm.rds_cpu.alarm_name
}
