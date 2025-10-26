variable "sns_topic_name" {
  description = "Name of the SNS topic"
  type        = string
  default     = "App-Alerts"
}

variable "sms_subscriptions" {
  description = "List of phone numbers to subscribe to the SNS topic (E.164 format: +1234567890)"
  type        = list(string)
  default     = []
}
