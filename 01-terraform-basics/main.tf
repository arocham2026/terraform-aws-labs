
provider "aws" {
  region = "eu-north-1"
}
# DATA SOURCES: IDENTIDAD DE AWS ##
# Consulta información de la cuenta y la identidad utilizada para autenticarse.
# No crea ni modifica infraestructura.
data "aws_caller_identity" "current" {}

# OUTPUTS: INFORMACIÓN DE LA CUENTA
# Expone los datos obtenidos mediante la Data Source anterior.
output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "aws_user_arn" {
  value = data.aws_caller_identity.current.arn
}

# DATA SOURCES: RED
# Consulta la Default VPC existente en AWS para utilizarla como referencia.
data "aws_vpc" "default" {
  default = true
}

# RESOURCES: SECURITY GROUP
# Crea un grupo de seguridad asociado a la Default VPC.
# Permite conexiones SSH desde una IP concreta y tráfico saliente IPv4.
resource "aws_security_group" "lab_sg" {
  name        = "terraform-lab-sg"
  description = "Security Group managed by Terraform"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["163.116.243.110/32"]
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
