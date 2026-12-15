variable "project" {
  description = "Nom du projet"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement"
  type        = string
}

variable "region" {
  description = "Région AWS"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage CIDR du VPC"
  type        = string
}

variable "azs" {
  description = "Zones de disponibilité utilisées"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "CIDR des sous-réseaux publics (un par zone)"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "CIDR des sous-réseaux privés (un par zone)"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "true : une NAT Gateway partagée ; false : une par zone"
  type        = bool
}
