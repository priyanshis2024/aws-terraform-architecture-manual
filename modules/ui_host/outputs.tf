output "bucket_object_url" {
  value = aws_s3_bucket.flashcards_bucket.arn
}

output "cloudfront_url" {
  value = aws_cloudfront_distribution.flashcards.domain_name
}
