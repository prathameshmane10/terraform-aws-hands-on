output "development_bucket_name" {
  value = aws_s3_bucket.dev_bucket.bucket
}


output "staging_bucket_name" {
  value = aws_s3_bucket.staging_bucket.bucket
}

output "production_bucket_name" {
  value = aws_s3_bucket.prod_bucket.bucket
}