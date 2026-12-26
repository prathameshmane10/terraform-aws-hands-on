resource "aws_instance" "demo_instance" {
  ami           = nonsensitive(data.aws_ssm_parameter.al2023-ami.value)
  instance_type = "t3.micro"

  subnet_id = sort(data.aws_subnets.default.ids)[0]

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  associate_public_ip_address = false

  metadata_options {
    http_tokens                 = "required"
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name        = "terraform-demo-instance"
    Environment = "Terraform Demo"
    ManagedBy   = "Terraform"
  }

}