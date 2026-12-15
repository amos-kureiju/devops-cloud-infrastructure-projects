variable "aws_region" {
  description = "AWS region utama untuk deployment"
  type        = string
  default     = "us-west-2"
}

variable "domain_name" {
  description = "Nama domain internal untuk Private Hosted Zone"
  type        = string
  default     = "corp.internal"
}

variable "primary_vpc_id" {
  description = "ID VPC utama yang terhubung ke Private Hosted Zone"
  type        = string
  default     = "vpc-09cda2c938e687f27"
}

variable "secondary_vpc_ids" {
  description = "Daftar ID VPC tambahan untuk resolusi DNS lintas VPC"
  type        = list(string)
  default     = ["vpc-0a1b2c3d4e5f67890"]
}

variable "app_private_ip" {
  description = "Alamat IP privat server aplikasi"
  type        = string
  default     = "10.0.10.25"
}

variable "db_private_ip" {
  description = "Alamat IP privat server database"
  type        = string
  default     = "10.0.20.50"
}
