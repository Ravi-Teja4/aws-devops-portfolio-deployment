// filepath: modules/alb/outputs.tf
output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = aws_lb.app_lb.arn
}

output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = aws_lb.app_lb.dns_name
}

output "alb_zone_id" {
  description = "Zone ID of the ALB (for Route53 alias records)"
  value       = aws_lb.app_lb.zone_id
}

output "alb_security_group_id" {
  description = "Security group ID attached to ALB"
  value       = aws_security_group.alb_sg.id
}

output "alb_target_group_arn" {
  description = "Target group ARN"
  value       = aws_lb_target_group.app_tg.arn
}
output "alb_sg_id" {
  value = aws_security_group.alb_sg.id
}

