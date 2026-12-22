resource "aws_security_group" "public" {
  name        = "Public SG"
  description = "Allows http and ssh"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 80
    protocol    = "TCP"
    to_port     = 80
    cidr_blocks = [var.all_traffic]
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = [var.all_traffic]
  }
}

resource "aws_security_group" "private" {
  name        = "Private SG"
  description = "Allows http and ssh"
  vpc_id      = var.vpc_id

  ingress {
    from_port       = 80
    protocol        = "TCP"
    to_port         = 80
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    from_port       = 22
    protocol        = "TCP"
    to_port         = 22
    security_groups = [aws_security_group.bastion.id] # enables ssh from bation to private ec2
  }

  egress {
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
    cidr_blocks = [var.all_traffic]
  }
}

resource "aws_security_group" "bastion" {
  name        = "Bastion SG"
  description = "Enables access to bastion host via SSH"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 22
    protocol    = "TCP"
    to_port     = 22
    cidr_blocks = [var.my_ip] # restricted to admin laptop
  }

  egress {
    from_port   = 22
    protocol    = "TCP"
    to_port     = 22
    cidr_blocks = [var.vpc_cidr]
  }
}

resource "aws_security_group" "alb" {
  name        = "ALB SG"
  description = "Allows HTTP traffic to the Application Load Balancer"
  vpc_id      = var.vpc_id

  # Allow HTTP traffic from the internet
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow outbound traffic to app servers
  egress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  tags = {
    Name = "ALB SG"
  }
}