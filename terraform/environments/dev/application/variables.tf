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

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
}

variable "state_bucket" {
  description = "Bucket S3 de l'état Terraform de l'environnement"
  type        = string
}
