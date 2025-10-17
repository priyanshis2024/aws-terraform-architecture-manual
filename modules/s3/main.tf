resource "aws_s3_bucket" "bucket" {
  bucket = "${var.env}-${var.bucket_name}"

  # count = var.s3_resource_count

  tags = {
    Name        = "${var.env}-${var.bucket_name}"
    Environment = var.env
  }
}
