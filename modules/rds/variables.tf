variable "namespace" {
  type = string
  description = "Préfixe commun pour nommer les ressources"
}
variable "vpc_id" {
  type = string
  description = "ID du VPC où déployer la base de données"
}
variable "private_subnet_ids" { type = list(string) }
variable "db_sg_id" {
  type = string
  description = "ID du groupe de sécurité à attacher à RDS"
}

variable "allocated_storage" {
  description = "Stockage initial"
  type        = number
}

variable "db_name" {
  description = "Nom de la base de données"
  type        = string
}

variable "engine" {
  description = " type (mysql, postgres, etc)"
  type        = string
}

variable "engine_version" {
  description = "Version du moteur DB"
  type        = string
}

variable "instance_class" {
  description = " type "
  type        = string
}

variable "username" {
  description = "utilisateur"
  type        = string
}

variable "password" {
  description = "Mot de passe"
  type        = string
  sensitive   = true
}

variable "parameter_group_name" {
  description = "Nom du groupe"
  type        = string
}

variable "skip_final_snapshot" {
  description = "ignorer snapshot"
  type        = bool
  default     = true
}

variable "apply_immediately" {
  description = "Appliquer les modifications"
  type        = bool
  default     = false
}

variable "max_allocated_storage" {
  description = "Stockage maximal auto-scaling"
  type        = number
  default     = 0
}

variable "environment" {
  description = " tag"
  type        = string
  default     = "dev"
}

variable "identifier" {
  description = "Identifiant instance"
  type        = string
}
