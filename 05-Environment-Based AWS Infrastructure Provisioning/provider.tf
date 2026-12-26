provider "aws" {
  region  = "ap-southeast-2"
  profile = "terraform-iac-user"

  default_tags {
    tags = {
      Project   = "EventCrm"
      ManagedBy = "Terraform"
      Onwer     = "DevOps Team"
    }
  }
}