
provider "aws" {
  region = "eu-north-1"
}

data "aws_caller_identity" "current" {}

output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "aws_user_arn" {
  value = data.aws_caller_identity.current.arn
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "lab_sg" {
  name        = "terraform-lab-sg"
  description = "Security Group managed by Terraform"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["163.116.169.116/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "terraform-lab-sg"
    Environment = "lab"
    ManagedBy   = "Terraform"
  }
}
