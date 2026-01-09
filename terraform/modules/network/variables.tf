variable "vpc_cidr" {
  description = "CIDR de la VPC"
  type        = string
}

variable "public_subnets" {
  description = "CIDR des subnets publics"
  type        = list(string)
}

variable "private_subnets" {
  description = "CIDR des subnets privés"
  type        = list(string)
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
}

variable "project_name" {
  type = string
}
