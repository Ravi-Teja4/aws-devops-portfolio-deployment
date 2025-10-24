output "vpc_id" {
  description = "VPC ID from VPC module"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs from VPC module"
  value       = module.vpc.public_subnet_ids
}
output "internet_gateway_id" {
  description = "Internet Gateway ID from VPC module"
  value       = module.vpc.internet_gateway_id
}
