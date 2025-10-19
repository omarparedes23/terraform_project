# Création d'un groupe de sous-réseaux pour la base de données RDS
resource "aws_db_subnet_group" "db-subnet-group" {
  name       = "${var.namespace}-db-subnet-group"
  subnet_ids = var.private_subnet_ids
  tags = {
    Name = "${var.namespace}-db-subnet-group"
  }
}

# Provisionnement de l'instance RDS avec les paramètres spécifiés
resource "aws_db_instance" "db_instance" {
  allocated_storage       = var.allocated_storage
  db_name                 = var.db_name
  engine                  = var.engine
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  username                = var.username
  password                = var.password
  db_subnet_group_name   = aws_db_subnet_group.db-subnet-group.name
  vpc_security_group_ids = [var.db_sg_id]
  multi_az               = true
  parameter_group_name    = var.parameter_group_name
  skip_final_snapshot     = var.skip_final_snapshot
  apply_immediately       = var.apply_immediately
  max_allocated_storage   = var.max_allocated_storage
  identifier = var.identifier
  tags = {
    Name        = "${var.db_name}"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
