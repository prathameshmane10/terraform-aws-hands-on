resource "aws_security_group" "ec2_sg" {
  name        = "terraform-demo-sg"
  description = "Security group for Terraform demo EC2 instance"
  vpc_id      = data.aws_vpc.default.id


  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "terraform-demo-sg"
    Environment = "Terraform Demo"
    ManagedBy   = "Terraform"
  }
}