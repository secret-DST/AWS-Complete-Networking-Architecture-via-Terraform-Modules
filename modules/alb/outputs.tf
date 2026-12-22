output "alb_dns_name" {
  description = "DNS name of the application load balancer"
  value       = aws_lb.app_server.dns_name
}

output "alb_arn" {
  description = "ARN of the application load balancer"
  value       = aws_lb.app_server.arn
}