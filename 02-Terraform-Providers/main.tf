resource "aws_s3_bucket" "practice_bucket" {
  bucket = "prathamesh-bucket-2004"

  tags = {
    Name       = "prathamesh"
    Envronment = "Development"
    ManagedBy  = "Terraform"
    Project    = "Terraform Hands-On"

  }
}

#Enable Versioning on the S3 Bucket
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.practice_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

#Enable Server-Side Encryption on the S3 Bucket
resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
  bucket = aws_s3_bucket.practice_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


#Block Public Access on the S3 Bucket
resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket = aws_s3_bucket.practice_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


#Enforce bucket owner ownership on the S3 Bucket
resource "aws_s3_bucket_ownership_controls" "ownership_controls" {
  bucket = aws_s3_bucket.practice_bucket.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}