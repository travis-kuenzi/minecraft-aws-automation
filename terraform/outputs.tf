output "public_ip" {
  description = "Public IP address of the Minecraft EC2 instance."
  value       = aws_instance.minecraft.public_ip
}

output "minecraft_server_address" {
  description = "Address to use in the Minecraft client."
  value       = "${aws_instance.minecraft.public_ip}:25565"
}

output "ssh_private_key_file" {
  description = "Private key generated for Ansible to configure the instance. Do not commit this file."
  value       = local_sensitive_file.private_key.filename
}
