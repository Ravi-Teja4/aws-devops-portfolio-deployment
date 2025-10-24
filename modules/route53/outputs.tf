output "route53_record_fqdn" {
  description = "FQDN of the Route53 record pointing to ALB"
  value       = aws_route53_record.app_alias.fqdn
}
