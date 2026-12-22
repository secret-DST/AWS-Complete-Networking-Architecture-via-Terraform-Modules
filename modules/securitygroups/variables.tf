variable "vpc_id" {
  description = "ID of VPC"
  type        = string
}

variable "my_ip" {
  description = "IP address of admin laptop"
  type        = string
}

variable "all_traffic" {
  description = "allows all traffic"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR range of VPC"
  type        = string
}

variable "public_subnet2a_cidr" {
  description = "CIDR block of public subnet 2a"
  type        = string
}
