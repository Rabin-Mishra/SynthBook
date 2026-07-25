resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# S3 Bucket for Media & Model Backups
resource "aws_s3_bucket" "synthbook_assets" {
  bucket        = "synthbook-assets-${var.environment}-${random_id.bucket_suffix.hex}"
  force_destroy = false

  tags = {
    Name = "${var.environment}-synthbook-assets-bucket"
  }
}

resource "aws_s3_bucket_versioning" "assets_versioning" {
  bucket = aws_s3_bucket.synthbook_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "assets_encryption" {
  bucket = aws_s3_bucket.synthbook_assets.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
