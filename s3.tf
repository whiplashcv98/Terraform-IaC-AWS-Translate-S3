# Request bucket (input JSON)
resource "aws_s3_bucket" "request_bucket" {
  bucket        = var.request_bucket_name
  force_destroy = true
}

# Response bucket (output JSON)
resource "aws_s3_bucket" "response_bucket" {
  bucket        = var.response_bucket_name
  force_destroy = true
}

# Lifecycle policy for request bucket
resource "aws_s3_bucket_lifecycle_configuration" "request_lifecycle" {
  bucket = aws_s3_bucket.request_bucket.id

  rule {
    id     = "expire-objects"
    status = "Enabled"

    filter {} # Expire all objects

    expiration {
      days = 7
    }
  }
}

# Lifecycle policy for response bucket
resource "aws_s3_bucket_lifecycle_configuration" "response_lifecycle" {
  bucket = aws_s3_bucket.response_bucket.id

  rule {
    id     = "expire-objects"
    status = "Enabled"

    filter {} # Expire all objects

    expiration {
      days = 30
    }
  }
}