#Dev Bucket configuration
resource "aws_s3_bucket" "dev_bucket" {
  bucket_prefix = "company-dev-bucket-"

  tags = {
    Name        = "Company Dev Bucket"
    Environment = "Development"
    ManagedBy   = "Terraform"
    Project     = "S3 Lifecycle Management"
    owner       = "devops-team"
    cost-center = "cc-001"
  }

}

#Staging Bucket configuration
resource "aws_s3_bucket" "staging_bucket" {
  bucket_prefix = "company-staging-bucket-"

  tags = {
    Name        = "Company staging Bucket"
    Environment = "staging"
    ManagedBy   = "Terraform"
    Project     = "S3 Lifecycle Management"
    owner       = "qa_team"
    cost-center = "cc-002"
  }
}


#Production Bucket configuration
resource "aws_s3_bucket" "prod_bucket" {
  bucket_prefix = "company-prod-bucket-"

  tags = {
    Name        = "Company Production Bucket"
    Environment = "Production"
    ManagedBy   = "Terraform"
    Project     = "S3 Lifecycle Management"
  }
}