
#===========================================================
# VPC: Virtual Private Cloud
#===========================================================
#
# Una VPC es una red virtual privada dentro de AWS.
# Define nuestro espacio de direcciones IP y permite
# desplegar recursos de infraestructura dentro de esa red.
#
# En este ejemplo creamos:
#   1. Una VPC.
#   2. Una subnet pública.
#   3. Una subnet privada.
#
#===========================================================


#-----------------------------------------------------------
# 1. RESOURCE: AWS VPC
#-----------------------------------------------------------
#
# resource "aws_vpc" "lab-vpc-1"
#   - resource: declara un recurso que Terraform gestionará.
#   - aws_vpc: tipo de recurso correspondiente a una VPC.
#   - lab-vpc-1: nombre lógico para identificarlo en Terraform.
#
# cidr_block:
#   - Define el rango de direcciones IPv4 de la VPC.
#   - 10.0.0.0/16 = 65.536 direcciones IP.
#   - Rango: 10.0.0.0 - 10.0.255.255.
#   - Las subnets deberán utilizar rangos dentro de este CIDR.
#
# enable_dns_support:
#   - Habilita la resolución DNS dentro de la VPC.
#   - Permite resolver nombres de dominio mediante DNS.
#
# enable_dns_hostnames:
#   - Habilita la asignación de nombres DNS a las instancias
#     EC2, según su configuración.
#   - Requiere tener habilitado DNS Support.
#
# tags:
#   - Permite añadir metadatos para identificar el recurso.
#   - Name: etiqueta utilizada habitualmente en la consola AWS.
#   - lab_vpc_1: nombre visual de nuestra VPC.
#
resource "aws_vpc" "lab-vpc-1" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name = "lab_vpc_1"
  }
}


#-----------------------------------------------------------
# 2. RESOURCE: AWS SUBNET - PUBLIC
#-----------------------------------------------------------
#
# resource "aws_subnet" "lab-vpc-subnet-public"
#   - resource: declara el recurso que Terraform gestionará.
#   - aws_subnet: tipo de recurso correspondiente a una subnet.
#   - lab-vpc-subnet-public: nombre lógico en Terraform.
#
# vpc_id:
#   - Identifica la VPC a la que pertenece esta subnet.
#   - aws_vpc.lab-vpc-1.id referencia el ID de la VPC creada.
#   - Terraform obtiene automáticamente el ID generado por AWS.
#   - Establece una dependencia entre ambos recursos.
#
# cidr_block:
#   - Define el rango IP de la subnet.
#   - 10.0.0.0/24 = 256 direcciones IP.
#   - Rango: 10.0.0.0 - 10.0.0.255.
#   - AWS reserva 5 direcciones, por lo que quedan 251 utilizables.
#   - Este rango está incluido dentro del CIDR de la VPC.
#
# availability_zone:
#   - Indica la zona de disponibilidad donde se despliega.
#   - eu-north-1a pertenece a la región eu-north-1 (Stockholm).
#   - Una subnet solo puede pertenecer a una Availability Zone.
#
# map_public_ip_on_launch:
#   - Controla la asignación automática de IPv4 públicas
#     a las nuevas instancias EC2 lanzadas en esta subnet.
#   - true: habilita la asignación automática.
#   - false: deshabilita la asignación automática.
#   - IMPORTANTE: no proporciona conectividad a Internet.
#     También necesitamos un Internet Gateway y una ruta adecuada.
#
# tags:
#   - Permite identificar y organizar la subnet.
#   - Name: etiqueta visual del recurso en AWS.
#   - lab_vpc_subnet_public: nombre de nuestra subnet pública.
#
resource "aws_subnet" "lab-vpc-subnet-public" {
  vpc_id                  = aws_vpc.lab-vpc-1.id
  cidr_block              = "10.0.0.0/24"
  availability_zone       = "eu-north-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "lab_vpc_subnet_public"
  }
}


#-----------------------------------------------------------
# 3. RESOURCE: AWS SUBNET - PRIVATE
#-----------------------------------------------------------
#
# resource "aws_subnet" "lab-vpc-subnet-private"
#   - resource: declara el recurso que Terraform gestionará.
#   - aws_subnet: tipo de recurso correspondiente a una subnet.
#   - lab-vpc-subnet-private: nombre lógico en Terraform.
#
# vpc_id:
#   - Identifica la VPC a la que pertenece esta subnet.
#   - aws_vpc.lab-vpc-1.id referencia el ID de la VPC creada.
#   - Ambas subnets pertenecen a la misma VPC.
#
# cidr_block:
#   - Define el rango IP de la subnet.
#   - 10.0.1.0/24 = 256 direcciones IP.
#   - Rango: 10.0.1.0 - 10.0.1.255.
#   - AWS reserva 5 direcciones, por lo que quedan 251 utilizables.
#   - No se solapa con el rango de la subnet pública.
#
# availability_zone:
#   - Indica la zona de disponibilidad donde se despliega.
#   - eu-north-1b pertenece a la región eu-north-1.
#   - Utilizar otra AZ permite distribuir recursos entre zonas
#     y mejorar la disponibilidad de la infraestructura.
#
# tags:
#   - Permite identificar y organizar la subnet.
#   - Name: etiqueta visual del recurso en AWS.
#   - lab_vpc_subnet_private: nombre de nuestra subnet privada.
#
# NOTA:
#   - No se ha configurado map_public_ip_on_launch.
#   - AWS utiliza false por defecto para este atributo.
#   - Esto evita la asignación automática de IPv4 públicas.
#   - La condición de subnet privada depende también de sus rutas.
#
resource "aws_subnet" "lab-vpc-subnet-private" {
  vpc_id            = aws_vpc.lab-vpc-1.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "lab_vpc_subnet_private"
  }
}