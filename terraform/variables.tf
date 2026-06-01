variable "aws_region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for AWS resources."
  type        = string
  default     = "minecraft-server"
}

variable "instance_type" {
  description = "EC2 instance type. t2.micro is inexpensive but limited for Minecraft."
  type        = string
  default     = "t2.micro"
}

variable "ssh_cidr" {
  description = "CIDR block allowed to SSH for Ansible configuration. Use your public IP with /32."
  type        = string
}

variable "minecraft_cidr" {
  description = "CIDR block allowed to connect to Minecraft port 25565."
  type        = string
  default     = "0.0.0.0/0"
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB."
  type        = number
  default     = 12
}
