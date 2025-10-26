# Create SNS Topic
resource "aws_sns_topic" "app_topic" {
  name = var.sns_topic_name
  tags = {
    Name = var.sns_topic_name
  }
}
# Subscribe phone numbers to the topic (SMS)
resource "aws_sns_topic_subscription" "sms_subscriptions" {
  count = length(var.sms_subscriptions)

  topic_arn = aws_sns_topic.app_topic.arn
  protocol  = "sms"
  endpoint  = var.sms_subscriptions[count.index]
}
