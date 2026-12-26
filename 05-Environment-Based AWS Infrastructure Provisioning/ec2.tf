resource "aws_instance" "eventCrm-server" {
  ami           = nonsensitive(data.aws_ssm_parameter.al2023-ami.value)
  instance_type = var.instance_type

  subnet_id = sort(data.aws_subnets.default.ids)[0]

  vpc_security_group_ids = [aws_security_group.eventCrm-sg.id]

  associate_public_ip_address = false


  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name = local.ec2_name
  }

}