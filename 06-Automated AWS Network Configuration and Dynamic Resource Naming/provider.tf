provider "aws" {
  region  = "ap-southeast-2"
  profile = "terraform-iac-user"

  default_tags {
    tags = {
      Project     = "EventCrm"
      Environment = "dev"
      Department  = "DevOps"
      ManagedBy   = "Terraform"
    }
  }
}