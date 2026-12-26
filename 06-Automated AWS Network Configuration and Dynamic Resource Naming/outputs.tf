output "vpc_id" {
  description = "EventCRM VPC ID"
  value       = aws_vpc.eventCrm-vpc.id
}

output "vpc_cidr" {
  description = "EventCRM VPC CIDR block"
  value       = aws_vpc.eventCrm-vpc.cidr_block

}

output "availability_zones" {
  description = "Selected Availability Zones"
  value       = local.availability_zones
}


output "subnet_cidrs" {
  description = "Calculated subnet CIDR blocks"
  value = {
    for key, subnet in aws_subnet.eventcrm_subnets : key => subnet.cidr_block
  }

}


output "subnet_names" {
  description = "Created subnet names"
  value = {
    for key, subnet in aws_subnet.eventcrm_subnets : key => subnet.tags["Name"]
  }

}