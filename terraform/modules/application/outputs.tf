output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.web.id
}

output "public_dns" {
  description = "Nom DNS public de l'instance"
  value       = aws_instance.web.public_dns
}

output "url" {
  description = "URL cliquable du site"
  value       = "http://${aws_instance.web.public_dns}"
}
