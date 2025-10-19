provider "aws" {
  region     = "eu-west-3"
}
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# appel du module networking
module "networking" {
  source       = "./modules/networking"
  namespace    = var.namespace
  vpc_cidr     = "10.0.0.0/16"
  public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]
  private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
}


# appel du module rds
module "rds" {
  source               = "./modules/rds"
  namespace = var.namespace
  db_name = var.db_name
  username          = var.db_username
  password          = var.db_password
  vpc_id               = module.networking.vpc_id
  private_subnet_ids   = module.networking.private_subnet_ids
  db_sg_id             = module.networking.sg_priv_id
  allocated_storage    = 10
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  parameter_group_name = "default.mysql8.0"
  max_allocated_storage = 20
  identifier = "mydb-omar"
}


# appel du module ec2
module "ec2" {
  source     = "./modules/ec2"
  namespace  = var.namespace
  sg_pub_id  = module.networking.sg_pub_id
  key_name   = var.key_name
  public_subnet_id      = module.networking.public_subnet_ids[0]
  wordpress_script_path = "${path.module}/install_wordpress.sh"
  db_endpoint = module.rds.db_instance_endpoint
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
}


# appel du module ebs
module "ebs" {
  source            = "./modules/ebs"
  namespace         = var.namespace
  availability_zone = module.ec2.instance_availability_zone
  instance_id       = module.ec2.instance_id
  volume_size       = 10
}

