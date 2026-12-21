resource "aws_subnet" "public_1" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block[0]
  availability_zone       = var.availability_zone[0]
  map_public_ip_on_launch = true

  tags = {
    "Name" = var.subnet_names[0]
  }
}

resource "aws_subnet" "public_2" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block[1]
  availability_zone       = var.availability_zone[1]
  map_public_ip_on_launch = true

  tags = {
    "Name" = var.subnet_names[1]
  }
}

resource "aws_subnet" "private_1" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block[2]
  availability_zone       = var.availability_zone[0]
  map_public_ip_on_launch = false

  tags = {
    "Name" = var.subnet_names[2]
  }
}

resource "aws_subnet" "private_2" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block[3]
  availability_zone       = var.availability_zone[1]
  map_public_ip_on_launch = false

  tags = {
    "Name" = var.subnet_names[3]
  }
}
