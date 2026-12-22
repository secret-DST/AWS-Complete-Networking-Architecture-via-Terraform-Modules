resource "aws_lb" "app_server" {
  name               = "demo-app-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [var.alb_security_group_id]
  subnets         = var.public_subnet_ids

  tags = {
    Name = "Demo Application Load Balancer"
  }
}

resource "aws_lb_target_group" "private_instances" {
  name        = "demo-app-targets"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = var.vpc_id
  target_type = "instance"

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "Private App Target Group"
  }
}

resource "aws_lb_target_group_attachment" "app_servers" {
  count = length(var.app_server_ids)

  target_group_arn = aws_lb_target_group.private_instances.arn
  target_id        = var.app_server_ids[count.index]
  port             = 80
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app_server.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.private_instances.arn
  }
}