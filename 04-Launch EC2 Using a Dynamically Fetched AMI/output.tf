output "ami_id" {
  description = "The latest Amazon Linux 2023 AMI ID"
  value       = nonsensitive(data.aws_ssm_parameter.al2023-ami.value)
}

output "vpc_id" {
  value = data.aws_vpc.default.id
}

output "subnet_ids" {
  value = data.aws_subnets.default.ids
}


output "instance_id" {
  value = aws_instance.demo_instance.id
}

output "instance_private_ip" {
  value = aws_instance.demo_instance.private_ip
}

output "instance_type" {
  value = aws_instance.demo_instance.instance_type
}

output "security_group_id" {
  value = aws_security_group.ec2_sg.id
}

output "selected_subnet_id" {
  value = aws_instance.demo_instance.subnet_id
}