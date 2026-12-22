terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.1"
    }
  }
}


resource "local_file" "dev" {
  filename = "${path.module}/dev.txt"
  content  = "Development Environment"
}


resource "local_file" "stage" {
  filename = "${path.module}/stage.txt"
  content  = "Staging Environment"
}

resource "local_file" "prod" {
  filename = "${path.module}/prod.txt"
  content  = "Production Environment"
}

