locals {
  resource_prefix = lower(
    replace("${var.project_name}-${var.environment}", " ", "-")
  )

  vpc_name = "${local.resource_prefix}--vpc"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Department  = var.department
    ManagedBy   = var.managed_by
  }

  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    var.availability_zone_count
  )

  subnet_definitions = {
    public-a = {
      tier     = "public"
      az_index = 0
      az_key   = "a"
      netnum   = 0
    }
    public-b = {
      tier     = "public"
      az_index = 1
      az_key   = "b"
      netnum   = 1
    }

    app-a = {
      tier     = "application"
      az_index = 0
      az_key   = "a"
      netnum   = 10
    }

    app-b = {
      tier     = "application"
      az_index = 1
      az_key   = "b"
      netnum   = 11
    }

    db-a = {
      tier     = "database"
      az_index = 0
      az_key   = "a"
      netnum   = 20
    }

    db-b = {
      tier     = "database"
      az_index = 1
      az_key   = "b"
      netnum   = 21
    }
  }


  # Dynamically calculate CIDRs and resource names
  subnets = {
    for key, subnet in local.subnet_definitions : key => {
      name = format(
        "%s-%s-%s",
        local.resource_prefix,
        subnet.tier,
        subnet.az_key
      )

      cidr_block = cidrsubnet(
        var.vpc_cidr,
        var.subnet_prefix_length - tonumber(split("/", var.vpc_cidr)[1]),
        subnet.netnum
      )

      availability_zone = local.availability_zones[subnet.az_index]

      tier = subnet.tier

    }
  }

}
