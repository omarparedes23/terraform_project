# récupère dynamiquement les zones de disponibilité
data "aws_availability_zones" "available" {}

# appel du module vpc qu'on va importer grâce à la commande terraform init, le lien du module vous fournit une documentation du module vpc "terraform-aws-modules/vpc/aws"
module "vpc" {
  source = "terraform-aws-modules/vpc/aws" #chemin depuis le registre .s'il était en local on aurait du écrire "./terraform-aws-modules/vpc/aws"
  name                             = "${var.namespace}-vpc"
  cidr                             = var.vpc_cidr
  azs                              = data.aws_availability_zones.available.names
  private_subnets                  = var.private_subnets
  public_subnets                   = var.public_subnets
  create_database_subnet_group     = true
  enable_nat_gateway               = true
  single_nat_gateway               = true
  tags = {
    Name        = "${var.namespace}-vpc"  
    Environment = var.namespace
    ManagedBy   = "Terraform"
  }
}

# SG pour autoriser les connexions  depuis n'importe quel hôte
resource "aws_security_group" "allow_pub" {
  name        = "${var.namespace}-allow"
  description = "Autoriser le trafic entrant SSL et HTTP"
  vpc_id      = module.vpc.vpc_id

  ingress {
    description = "SSL "
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "HTTP depuis Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "${var.namespace}-allow_pub"
  }
}

#SG pour autoriser uniquement les connexions Mysql à partir de sous-réseaux publics VPC
resource "aws_security_group" "allow_priv" {
  name        = "${var.namespace}-allow_priv"
  description = "Autoriser le trafic entrant "
  vpc_id      = module.vpc.vpc_id

  ingress {
    description = "Port Mysql"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    security_groups = [aws_security_group.allow_pub.id]
  }
  ingress {
    description = "HTTP uniquement pour les clients internes au VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.namespace}-allow_priv"
  }
}
