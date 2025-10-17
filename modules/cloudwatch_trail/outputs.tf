output "log_group_arn" {
  value = aws_cloudwatch_log_group.cloudwatch_log_group.arn
}

output "role_arn" {
  value = aws_iam_role.cloudwatch_log_role.arn
}

output "role_name" {
  value = aws_iam_role.cloudwatch_log_role.name
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.cloudwatch_log_group.name
}

output "policy_name" {
  value = aws_iam_role_policy.cloudwatch_log_policy.name
}

# output "cloudtrail_arn" {
#   value = aws_cloudtrail.trail.arn
# }

# output s3_bucket_name {
#     value = aws_cloudtrail.trail.s3_bucket_name
# }