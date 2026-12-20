output "bucket_name" {
  value = aws_s3_bucket.practice_bucket.id
}

output "bucket_arn" {
  value = aws_s3_bucket.practice_bucket.arn
}


output "bucket_region" {
  value = aws_s3_bucket.practice_bucket.region
}