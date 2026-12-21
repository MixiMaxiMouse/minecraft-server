# Minecraft Server — Terraform + Ansible

Infrastructure-as-Code project to deploy a Minecraft Java Edition server on AWS.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) ≥ 1.5
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/) ≥ 2.14
- AWS CLI configured (`aws configure`)
- An AWS EC2 Key Pair (for SSH access)

## Quick Start

```bash
# 1. Provision the AWS VM
cd terraform
cp terraform.tfvars.example terraform.tfvars   # edit with your values
terraform init
terraform plan
terraform apply

# 2. Update Ansible inventory with the new IP
cd ../ansible
cp inventory/hosts.ini.example inventory/hosts.ini
# Replace MINECRAFT_SERVER_IP and key path in inventory/hosts.ini with the values from step 1

# 3. Deploy Minecraft
ansible-playbook playbook.yml

# 4. Connect from your Minecraft client!
# Use the IP:25565 shown in terraform output
```

## Project Structure

```
.
├── terraform/                  # Infrastructure provisioning
│   ├── main.tf                 # EC2 instance + security group
│   ├── variables.tf            # Input variables
│   ├── outputs.tf              # Useful outputs (IP, SSH command)
│   └── terraform.tfvars.example
│
├── ansible/                    # Server configuration
│   ├── ansible.cfg             # Ansible settings
│   ├── playbook.yml            # Main playbook
│   ├── inventory/
│   │   └── hosts.ini.example   # Server inventory template
│   └── roles/
│       └── minecraft/          # Minecraft role
│           ├── defaults/       # Default variables
│           ├── tasks/          # Installation steps
│           ├── templates/      # Config file templates
│           ├── handlers/       # Service restart handlers
│           └── files/          # Static files
│
└── README.md
```

## Customization

Edit `ansible/roles/minecraft/defaults/main.yml` to change server settings,
or override them in `ansible/playbook.yml` under the `vars:` section.

## Teardown

```bash
cd terraform
terraform destroy
```
