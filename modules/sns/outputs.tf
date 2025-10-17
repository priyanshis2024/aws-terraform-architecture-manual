output "sns_topic_arn" {
  value = aws_sns_topic.s3_uploads.arn
}

output "sns_topic_id" {
  value = aws_sns_topic.s3_uploads.id
}
