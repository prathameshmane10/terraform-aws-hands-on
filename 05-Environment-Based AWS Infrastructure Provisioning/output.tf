output "environment" {
  description = "The environment for which the infrastructure is provisioned"
  value       = var.environment
}

output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.eventCrm-server.id
}

output "instance_name" {
  description = "The name of the EC2 instance"
  value       = local.ec2_name
}

output "instance_type" {
  description = "The type of the EC2 instance"
  value       = aws_instance.eventCrm-server.instance_type
}

output "ami_id" {
  description = "The AMI ID used for the EC2 instance"
  value       = nonsensitive(data.aws_ssm_parameter.al2023-ami.value)
}

output "vpc_id" {
  description = "The ID of the default VPC"
  value       = data.aws_vpc.default.id
}

output "subnet_ids" {
  description = "The IDs of the available subnets in the default VPC"
  value       = data.aws_subnets.default.ids
}

output "security_group_id" {
  description = "The ID of the security group created for the EC2 instance"
  value       = aws_security_group.eventCrm-sg.id
}

output "root_volume_size" {
  description = "The size of the root volume for the EC2 instance"
  value       = var.root_volume_size
}
