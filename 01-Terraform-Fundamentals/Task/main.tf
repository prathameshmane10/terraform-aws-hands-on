terraform {
  required_providers {
    local = {
        source = "hashicorp/local"
        version = "~> 2.5"
    }
  }
}

locals {
    environment = [
        "dev",
        "qa",
        "prod"
    ]
}


resource "local_file" "env_files" {
    for_each = toset(local.environment)
    filename = "${path.module}/${each.key}.txt"
    content = "This is the ${each.key} environment."
}