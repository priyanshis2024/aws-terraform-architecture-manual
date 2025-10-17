resource "aws_cloudwatch_log_group" "cloudwatch_log_group" {
  name = "${var.env}-${var.log_group_name}-group"
  retention_in_days = var.retention_in_days
}

resource "aws_iam_role" "cloudwatch_log_role" {
  name = "${var.env}-${var.log_group_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "cloudtrail.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "cloudwatch_log_policy" {
  name = "${var.env}-${var.log_group_name}-policy"

  role = aws_iam_role.cloudwatch_log_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ]
      Resource = "${aws_cloudwatch_log_group.cloudwatch_log_group.arn}:*"
    }]
  })
}

# resource "aws_cloudtrail" "trail" {
#   name                       = var.trail_name
#   s3_bucket_name             = var.bucket_name
#   include_global_service_events = true
#   is_multi_region_trail      = true
#   enable_logging             = true
#   cloud_watch_logs_group_arn = aws_cloudwatch_log_group.cloudwatch_log_group.arn
#   cloud_watch_logs_role_arn  = aws_iam_role.cloudwatch_log_role.arn
# }

