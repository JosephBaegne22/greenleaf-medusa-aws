output "alb_dns_name" {
  description = "DNS public de l'Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "db_endpoint" {
  description = "Endpoint de la base de données PostgreSQL"
  value       = module.data.db_endpoint
}

output "redis_endpoint" {
  description = "Endpoint du cluster Redis"
  value       = module.data.redis_endpoint
}

output "cloudwatch_dashboard_url" {
  description = "URL du dashboard CloudWatch"
  value       = module.monitoring.dashboard_url
}

output "cloudwatch_alarms" {
  description = "Liste des alarmes CloudWatch créées"
  value       = module.monitoring.alarm_names
}

output "s3_bucket_name" {
  description = "Nom du bucket S3 pour les médias Medusa"
  value       = module.storage.bucket_name
}