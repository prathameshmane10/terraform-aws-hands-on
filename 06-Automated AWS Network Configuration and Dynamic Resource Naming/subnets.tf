resource "aws_subnet" "eventcrm_subnets" {
  for_each = local.subnets

  vpc_id = aws_vpc.eventCrm-vpc.id

  cidr_block = each.value.cidr_block

  availability_zone = each.value.availability_zone

  tags = merge(
    local.common_tags,
    {
      Name = each.value.name
      Tier = each.value.tier
    }
  )
}