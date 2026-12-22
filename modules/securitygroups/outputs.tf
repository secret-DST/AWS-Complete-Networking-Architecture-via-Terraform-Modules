output "public_sg_id" {
  value = aws_security_group.public.id
}

output "private_sg_id" {
  value = aws_security_group.private.id
}

output "bastion_security_group_id" {
  value = aws_security_group.bastion.id
}

output "alb_security_group_id" {
  value = aws_security_group.alb.id
}