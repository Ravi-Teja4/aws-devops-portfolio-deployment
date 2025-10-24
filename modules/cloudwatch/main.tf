# CPU Utilization Alarm for EC2 Instances
resource "aws_cloudwatch_metric_alarm" "ec2_cpu" {
  count               = length(var.ec2_instance_ids)
  alarm_name          = "${var.alarm_name_prefix}-EC2-${count.index + 1}-CPU"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = var.cpu_threshold
  alarm_description   = "Alarm when EC2 CPU exceeds threshold"
  dimensions = {
    InstanceId = var.ec2_instance_ids[count.index]
  }
  actions_enabled = true
}

# CPU Utilization Alarm for RDS
resource "aws_cloudwatch_metric_alarm" "rds_cpu" {
  alarm_name          = "${var.alarm_name_prefix}-RDS-CPU"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 300
  statistic           = "Average"
  threshold           = var.cpu_threshold
  alarm_description   = "Alarm when RDS CPU exceeds threshold"
  dimensions = {
    DBInstanceIdentifier = var.rds_instance_id
  }
  actions_enabled = true
}
