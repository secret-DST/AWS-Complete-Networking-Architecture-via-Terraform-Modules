variable "vpc_id" {
  description = "ID of VPC"
  type        = string
}

variable "all_traffic" {
  description = "CIDR range of all traffic"
  type        = string
}

variable "public_subnets_id" {
  description = "IDs of the 2 public subnets"
  type        = list(string)
}

variable "public_subnet1_id" {
  description = "ID of public subnet 2a"
  type        = string
}

variable "private_subnets_id" {
  description = "IDs of private subnets"
  type        = list(string)
}