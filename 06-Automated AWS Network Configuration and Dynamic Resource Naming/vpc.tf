resource "aws_vpc" "eventCrm-vpc" {
  cidr_block = var.vpc_cidr

  enable_dns_support = true

  enable_dns_hostnames = true


  tags = merge(local.common_tags, {
    Name = local.vpc_name
  })
}