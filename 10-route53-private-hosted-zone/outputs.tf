output "private_zone_id" {
  description = "Hosted Zone ID dari Route 53 Private Zone"
  value       = aws_route53_zone.private.zone_id
}

output "private_zone_name" {
  description = "Nama domain Private Hosted Zone"
  value       = aws_route53_zone.private.name
}

output "dns_records" {
  description = "Daftar FQDN internal yang terdaftar"
  value = [
    aws_route53_record.app_a.fqdn,
    aws_route53_record.db_a.fqdn,
    aws_route53_record.api_cname.fqdn
  ]
}
