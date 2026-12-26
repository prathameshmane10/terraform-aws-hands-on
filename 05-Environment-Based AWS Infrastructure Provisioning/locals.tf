locals {
  resource_prefix = "${lower(var.project_name)}-${var.environment}"

  ec2_name = "${local.resource_prefix}-server"

  security_group_name = "${local.resource_prefix}-sg"

  common_tags = {
    Environment = var.environment
  }
}