output "vpc_id" {
  value = aws_vpc.main.id # we need the vpc id 
  # as it is referenced in upcoming resources
}

output "vpc_cidr" {
  value = aws_vpc.main.cidr_block
}