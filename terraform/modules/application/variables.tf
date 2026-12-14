variable "project" {
  description = "Nom du projet (préfixe de nommage)"
  type        = string
}

variable "env" {
  description = "Nom de l'environnement (dev, staging, prod)"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC dans lequel créer le security group"
  type        = string
}

variable "subnet_id" {
  description = "ID du sous-réseau public qui héberge l'instance"
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}
