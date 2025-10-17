# S3 bucket resource
resource "aws_s3_bucket" "state_bucket" {
  bucket = var.bucket_name

  tags = {
    Name = var.bucket_name
  }
}

resource "aws_s3_bucket_versioning" "versioning_example" {
  bucket = aws_s3_bucket.state_bucket.id

  versioning_configuration {
    status = var.version_state
  }
}
