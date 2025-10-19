## Création d'un volume EBS dans la zone de disponibilité spécifiée
resource "aws_ebs_volume" "ebs_volume" {
  availability_zone = var.availability_zone
  size              = var.volume_size
  tags = {
    Name = "${var.namespace}-ebs-volume"
  }
}

# Attachement du volume EBS à l'instance EC2 spécifiée
resource "aws_volume_attachment" "ebs_vol_att" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.ebs_volume.id
  instance_id = var.instance_id
}
