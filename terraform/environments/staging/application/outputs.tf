output "public_dns" {
  description = "Nom DNS public de l'instance EC2"
  value       = module.application.public_dns
}

output "url" {
  description = "URL du site Nginx"
  value       = module.application.url
}
