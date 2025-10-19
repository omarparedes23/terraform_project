#Créez une source de données aws_ami pour sélectionner l'AMI disponible 
data "aws_ami" "amazon-linux-2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm*"]
  }
}

# Préparer le script user_data avec les variables de la base de données
data "template_file" "wordpress_script" {
  template = file(var.wordpress_script_path)
  vars = {
    db_endpoint = var.db_endpoint
    db_name     = var.db_name
    db_username = var.db_username
    db_password = var.db_password
  }
}
# Configurer l'instance EC2 
resource "aws_instance" "ec2_public" {
  ami                         = data.aws_ami.amazon-linux-2.id
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  key_name                    = var.key_name
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.sg_pub_id]
  user_data                   = data.template_file.wordpress_script.rendered

  tags = {
    "Name" = "${var.namespace}-EC2-PUBLIC"
  }
}


