variable "db_username" {
  type        = string
  description = "Utilisateur PostgreSQL"
  default     = "medusa"
}

variable "db_password" {
  type        = string
  description = "Mot de passe PostgreSQL"
  sensitive   = true
}