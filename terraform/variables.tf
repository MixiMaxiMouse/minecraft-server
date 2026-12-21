# ──────────────────────────────────────────────────────────────
# Variables — everything you might want to change lives here.
# Override them in terraform.tfvars or on the CLI:
#   terraform apply -var="instance_type=t3.large"
# ──────────────────────────────────────────────────────────────

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-north-1"
}

variable "instance_type" {
  description = <<-EOT
    EC2 instance type. Minecraft needs at least 2 GB RAM.
    t3.medium  = 2 vCPU / 4 GB  — good for 1-10 players
    t3.large   = 2 vCPU / 8 GB  — good for 10-20 players
    t3.xlarge  = 4 vCPU / 16 GB — good for 20+ players
  EOT
  type        = string
  default     = "c7i-flex.large"
}

variable "key_name" {
  description = "Name of an existing EC2 Key Pair for SSH access"
  type        = string
  default     = "my-minecraft-key"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH (use your IP + /32 for security)"
  type        = string
  default     = "0.0.0.0/0" # ⚠️ Lock this down in production!
}

variable "minecraft_port" {
  description = "Port the Minecraft server listens on"
  type        = number
  default     = 25565
}

variable "volume_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "server_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "minecraft-server"
}
