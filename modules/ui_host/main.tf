# S3 bucket for website
resource "aws_s3_bucket" "flashcards_bucket" {
  bucket = "${var.env}-${var.ui_bucket}"

  tags = {
    Name        = "${var.env}-${var.ui_bucket}"
    Environment = var.env
  }
}

# Block public access (keep bucket private)
resource "aws_s3_bucket_public_access_block" "flashcards" {
  bucket                  = aws_s3_bucket.flashcards_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# CloudFront Origin Access Control (OAC)
resource "aws_cloudfront_origin_access_control" "flashcards_oac" {
  name                              = "${var.env}-${var.ui_bucket}-oac"
  description                       = "OAC for ${var.env}-${var.ui_bucket}"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# S3 Bucket policy (allow only CloudFront OAC)
resource "aws_s3_bucket_policy" "flashcards" {
  bucket = aws_s3_bucket.flashcards_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "cloudfront.amazonaws.com"
        }
        Action   = "s3:GetObject"
        Resource = "${aws_s3_bucket.flashcards_bucket.arn}/*"
        Condition = {
          StringEquals = {
            "AWS:SourceArn" = aws_cloudfront_distribution.flashcards.arn
          }
        }
      }
    ]
  })
}

# Upload static site files
# resource "aws_s3_object" "index" {
#   bucket       = aws_s3_bucket.flashcards_bucket.id
#   key          = "index.html"
#   source       = "${path.module}/UI/index.html"
#   content_type = "text/html"
# }


resource "local_file" "user_app_html" {
  filename = "${path.module}/dist/index.html"

  content = replace(
    replace(
      file("${path.module}/UI/index.html.tpl"),
      "%%API_URL%%",
      var.appsync_api_url
    ),
    "%%API_KEY%%",
    var.appsync_api_key
  )
}

resource "aws_s3_object" "index" {
  bucket     = aws_s3_bucket.flashcards_bucket.id
  key        = "index.html"
  depends_on = [local_file.user_app_html]
  source     = "${path.module}/dist/index.html" # Use the local_file generated file
  # acl    = "public-read"
  content_type = "text/html"
}


resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.flashcards_bucket.id
  key          = "error.html"
  source       = "${path.module}/UI/error.html"
  content_type = "text/html"
}

# CloudFront distribution
resource "aws_cloudfront_distribution" "flashcards" {
  enabled             = true
  default_root_object = "index.html"

  origin {
    domain_name              = aws_s3_bucket.flashcards_bucket.bucket_regional_domain_name
    origin_id                = "s3-flashcards-origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.flashcards_oac.id
  }

  default_cache_behavior {
    target_origin_id       = "s3-flashcards-origin"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]
    compress        = true

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name        = "${var.env}-${var.ui_bucket}-cdn"
    Environment = var.env
  }
}

# resource "local_file" "user_app_html" {
#   filename = "${path.module}/dist/index.html"  # folder for generated HTML
#   content  = templatefile("${path.module}/UI/index.html.tpl", {
#     api_url = var.appsync_api_url   # pass via module variable
#     api_key = var.appsync_api_key   # pass via module variable
#   })
# }


