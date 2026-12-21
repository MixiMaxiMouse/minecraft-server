# ──────────────────────────────────────────────────────────────
# Provider — tells Terraform we're working with AWS
# ──────────────────────────────────────────────────────────────
terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# ──────────────────────────────────────────────────────────────
# Data sources — look up the latest Ubuntu 22.04 AMI
# ──────────────────────────────────────────────────────────────
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ──────────────────────────────────────────────────────────────
# Security Group — firewall rules for the instance
#
# 🔑 KEY CONCEPT: A security group is like a virtual firewall.
#    We open only what we need:
#    • SSH (port 22)       — so we can connect & run Ansible
#    • Minecraft (port 25565) — so players can join
# ──────────────────────────────────────────────────────────────
resource "aws_security_group" "minecraft" {
  name        = "${var.server_name}-sg"
  description = "Allow SSH and Minecraft traffic"

  # SSH access — restricted by allowed_ssh_cidr
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  # Minecraft Java Edition — open to the world so players can join
  ingress {
    description = "Minecraft Java"
    from_port   = var.minecraft_port
    to_port     = var.minecraft_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow ALL outbound traffic (the server needs to download things)
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.server_name}-sg"
  }
}

# ──────────────────────────────────────────────────────────────
# EC2 Instance — the actual virtual machine
#
# 🔑 KEY CONCEPT: This is where Minecraft will run.
#    Terraform creates it; Ansible configures it.
# ──────────────────────────────────────────────────────────────
resource "aws_instance" "minecraft" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.minecraft.id]

  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }

  tags = {
    Name = var.server_name
  }
}
