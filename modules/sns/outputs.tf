output "sns_topic_arn" {
  description = "ARN of the SNS topic"
  value       = aws_sns_topic.app_topic.arn
}


// filepath: [outputs.tf](http://_vscodecontentref_/1)
output "sns_sms_subscriptions" {
  description = "List of SNS SMS (phone number) subscriptions"
  value       = aws_sns_topic_subscription.sms_subscriptions[*].endpoint
}