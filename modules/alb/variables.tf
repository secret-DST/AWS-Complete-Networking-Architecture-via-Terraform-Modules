variable "vpc_id" {
  description = "VPC where the ALB and target group will operate"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the ALB"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Security group attached to the ALB"
  type        = string
}

variable "app_server_ids" {
  description = "IDs of private application servers"
  type        = list(string)
}