variable "public_subnet2a_id" {
  description = "ID of public subnet 2a"
  type        = string
}

variable "public_subnet2b_id" {
  description = "ID of public subnet 2b"
}

variable "ami" {
  description = "ami of ubuntu instance in eu"
  type        = string
}

variable "instance_type" {
  description = "instance type of ec2"
  type        = string
}

variable "key_name" {
  description = "name of key pair for ec2" # already created through aws console
  type        = string
}

variable "public_security_group_id" {
  description = "SG of public ec2, allowing http and ssh"
  type        = string
}

variable "private_subnet2a_id" {
  description = "ID of private subnet in AZ 2a"
  type        = string
}

variable "private_subnet2b_id" {
  description = "ID of private subnet in AZ 2b"
  type        = string
}

variable "private_security_group_id" {
  description = "SG of private subnet that only allows ssh"
  type        = string
}

variable "bastion_security_group_id" {
  description = "SG of bastion host allowing ssh from admin device"
  type        = string
}

