# SNS Topic
resource "aws_sns_topic" "s3_uploads" {
  name = "${var.env}-s3-uploads-topic"
}

# SNS Topic Subscription (SMS)
resource "aws_sns_topic_subscription" "sms_sub" {
  topic_arn = aws_sns_topic.s3_uploads.arn
  protocol  = "sms"
  endpoint  = var.notification_number
}
