variable "vpc_id" {
  description = "id of VPC"
  type        = string
}

variable "cidr_block" {
  description = "CIDR blocks of subnets"
  type        = list(string)
}

variable "availability_zone" {
  description = "AZs of subnets"
  type        = list(string)
}

variable "subnet_names" {
  description = "names of subnets"
  type        = list(string)
}