output "route53_zone_id" {
  description = "The Route53 hosted zone ID"
  value       = aws_route53_zone.main.zone_id
}

output "route53_record_fqdn" {
  description = "FQDN of the Route53 record pointing to ALB"
  value       = aws_route53_record.app_alias.fqdn
}
