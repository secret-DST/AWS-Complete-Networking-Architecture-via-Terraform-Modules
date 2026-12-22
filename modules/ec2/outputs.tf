output "web_server_id" {
  value = aws_instance.web_server.id
}

output "app_server_id" {
  value = aws_instance.app_server.id
}

output "app_server2_id" {
  value = aws_instance.app_server2.id
}

output "bastion_id" {
  value = aws_instance.bastion.id
}

output "web_server_public_ip" {
  value = aws_instance.web_server.public_ip
}

output "app_server_public_ip" {
  value = aws_instance.app_server.private_ip
}

output "app_server2_public_ip" {
  value = aws_instance.app_server2.private_ip
}

output "bastion_public_ip" {
  value = aws_instance.bastion.public_ip
}