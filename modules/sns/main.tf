# Create SNS Topic
resource "aws_sns_topic" "app_topic" {
  name = var.sns_topic_name
  tags = {
    Name = var.sns_topic_name
  }
}

# Subscribe emails to the topic
resource "aws_sns_topic_subscription" "email_subscriptions" {
  count = length(var.email_subscriptions)

  topic_arn = aws_sns_topic.app_topic.arn
  protocol  = "email"
  endpoint  = var.email_subscriptions[count.index]
}
