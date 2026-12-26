resource "aws_security_group" "eventCrm-sg" {
  name        = local.security_group_name
  description = "Security group for eventCrm ${var.environment}"
  vpc_id      = data.aws_vpc.default.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = local.security_group_name
  }
}