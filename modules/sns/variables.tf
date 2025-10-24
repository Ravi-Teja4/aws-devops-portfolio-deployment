variable "sns_topic_name" {
  description = "Name of the SNS topic"
  type        = string
  default     = "App-Alerts"
}

variable "email_subscriptions" {
  description = "List of email addresses to subscribe to the SNS topic"
  type        = list(string)
  default     = []
}
