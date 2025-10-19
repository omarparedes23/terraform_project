
variable "namespace" {
  description = "Nom de base pour toutes les ressources."
  type        = string
  default     = "wordpress-project"
}

variable "region" {
  description = "Région AWS utilisée."
  type        = string
  default     = "eu-west-3"
}

variable "key_name" {
  description = "Nom de la paire de clés SSH pour accéder à l'instance."
  type        = string
}

variable "db_name" {
  description = "Nom de la base de données."
  type        = string
  default     = "wordpressdb"
}

variable "db_username" {
  description = "Nom d'utilisateur administrateur de la base de données."
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Mot de passe de l'utilisateur de la base de données."
  type        = string
  sensitive   = true
}
