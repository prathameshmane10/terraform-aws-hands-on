terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}


resource "local_file" "demo" {
  filename = "${path.module}/welcome.txt"
  content  = "Hello, I am learning Terraform!"
}