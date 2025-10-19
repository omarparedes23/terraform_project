output "instance_public_ip" {
  value = module.ec2.instance_public_ip
  description = "public ip  EC2"
}
