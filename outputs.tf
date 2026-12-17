output "app_url" {
  value = "http://${aws_lb.app.dns_name}"
}

output "db_endpoint" {
  value = aws_db_instance.db.address
}
