# ──────────────────────────────────────────────────────────────
# Outputs — values printed after `terraform apply`
#
# 🔑 KEY CONCEPT: Outputs let you extract info from Terraform
#    to use elsewhere (like passing the IP to Ansible).
# ──────────────────────────────────────────────────────────────

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.minecraft.id
}

output "public_ip" {
  description = "Public IP — use this to connect from Minecraft client"
  value       = aws_instance.minecraft.public_ip
}

output "ssh_command" {
  description = "Quick SSH command to connect"
  value       = "ssh -i ~/.ssh/${var.key_name}.pem ubuntu@${aws_instance.minecraft.public_ip}"
}

output "minecraft_address" {
  description = "Address to enter in the Minecraft client"
  value       = "${aws_instance.minecraft.public_ip}:${var.minecraft_port}"
}
