resource "aws_s3_bucket" "datalake" {
  bucket        = "soc-analyst-datalake-\"
  force_destroy = true # Allows Terraform to delete the bucket even if it has logs (lab only!)
}

# Always block public access on security buckets!
resource "aws_s3_bucket_public_access_block" "datalake_block" {
  bucket                  = aws_s3_bucket.datalake.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Encrypt logs at rest
resource "aws_s3_bucket_server_side_encryption_configuration" "datalake_encryption" {
  bucket = aws_s3_bucket.datalake.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

data "aws_caller_identity" "current" {}
