output "alb_dns_name" {
  description = "DNS public de l'Application Load Balancer"
  value       = module.alb.alb_dns_name
}