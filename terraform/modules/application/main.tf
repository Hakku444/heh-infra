
locals {
  name = "${var.project}-${var.env}"
}

# Dernière AMI Amazon Linux 2023 (lue dans SSM, sans la coder en dur)
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_security_group" "web" {
  # checkov:skip=CKV_AWS_260:HTTP public exigé par le sujet (serveur web)
  # checkov:skip=CKV_AWS_382:Trafic sortant complet exigé par le sujet
  name        = "${local.name}-web-sg"
  description = "HTTP uniquement (pas de SSH)"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP depuis Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Tout le trafic sortant"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.name}-web-sg"
  }
}

resource "aws_instance" "web" {
  # checkov:skip=CKV_AWS_88:IP publique exigée par le sujet
  # checkov:skip=CKV2_AWS_41:Aucun accès AWS nécessaire depuis l'instance
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true
  monitoring                  = true
  ebs_optimized               = true

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  user_data_replace_on_change = true

  metadata_options {
    http_tokens = "required" # IMDSv2
  }


  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "${local.name}-web"
  }
}
# test scénario 5