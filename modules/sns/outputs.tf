output "sns_topic_arn" {
  description = "ARN of the SNS topic"
  value       = aws_sns_topic.app_topic.arn
}

output "sns_subscriptions" {
  description = "List of SNS subscriptions"
  value       = aws_sns_topic_subscription.email_subscriptions[*].endpoint
}
