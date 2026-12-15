terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_route53_zone" "private" {
  name    = var.domain_name
  comment = "Private Hosted Zone untuk layanan internal VPC"

  vpc {
    vpc_id     = var.primary_vpc_id
    vpc_region = var.aws_region
  }

  tags = {
    Project   = "10-route53-private-hosted-zone"
    ManagedBy = "Terraform"
  }
}

resource "aws_route53_zone_association" "secondary" {
  for_each   = toset(var.secondary_vpc_ids)
  zone_id    = aws_route53_zone.private.zone_id
  vpc_id     = each.value
  vpc_region = var.aws_region
}

resource "aws_route53_record" "app_a" {
  zone_id = aws_route53_zone.private.zone_id
  name    = "app.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [var.app_private_ip]
}

resource "aws_route53_record" "db_a" {
  zone_id = aws_route53_zone.private.zone_id
  name    = "db.${var.domain_name}"
  type    = "A"
  ttl     = 300
  records = [var.db_private_ip]
}

resource "aws_route53_record" "api_cname" {
  zone_id = aws_route53_zone.private.zone_id
  name    = "api.${var.domain_name}"
  type    = "CNAME"
  ttl     = 300
  records = ["app.${var.domain_name}"]
}
