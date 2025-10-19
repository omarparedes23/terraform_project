variable "namespace" { type = string }
variable "key_name" { type = string }
variable "public_subnet_id" { type = string }
variable "sg_pub_id" { type = string }
variable "wordpress_script_path" { type = string }
variable "db_endpoint" { type = string }
variable "db_name" { type = string }
variable "db_username" {
 type = string
 sensitive = true 
}
variable "db_password" { 
 type = string
 sensitive = true 
}
