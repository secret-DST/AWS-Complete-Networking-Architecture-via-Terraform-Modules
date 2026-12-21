output "public_subnet1" {
  value = aws_subnet.public_1.id
}

output "public_subnet2" {
  value = aws_subnet.public_2.id
}

output "private_subnet1" {
  value = aws_subnet.private_1.id
}

output "private_subnet2" {
  value = aws_subnet.private_2.id
}