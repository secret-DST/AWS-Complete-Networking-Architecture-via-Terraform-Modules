resource "aws_internet_gateway" "main" {
  vpc_id = var.vpc_id

  tags = {
    Name = "Demo IGW"
  }
}

resource "aws_route_table" "public" {
  vpc_id = var.vpc_id

  route {
    cidr_block = var.all_traffic
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    "Name" = "Public RT"
  }
}

resource "aws_route_table_association" "public_subnets" {
  for_each = {
    public_2a = var.public_subnets_id[0]
    public_2b = var.public_subnets_id[1]
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.public.id
}

resource "aws_eip" "nat" {
  domain = "vpc"
  tags = {
    Name = "nat-eip"
  }
}

resource "aws_nat_gateway" "demo" {
  allocation_id = aws_eip.nat.id
  subnet_id     = var.public_subnets_id[1]
  depends_on    = [aws_internet_gateway.main]
}

resource "aws_route_table" "private" {
  vpc_id = var.vpc_id

  route {
    cidr_block     = var.all_traffic
    nat_gateway_id = aws_nat_gateway.demo.id
  }

  tags = {
    "Name" = "Private RT"
  }
}

resource "aws_route_table_association" "private_subnets" {
  for_each = {
    public_2a = var.private_subnets_id[0]
    public_2b = var.private_subnets_id[1]
  }

  subnet_id      = each.value
  route_table_id = aws_route_table.private.id
}