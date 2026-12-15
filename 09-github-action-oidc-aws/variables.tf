variable "aws_region" {
  description = "AWS region untuk deployment resource"
  type        = string
  default     = "us-west-2"
}

variable "github_org" {
  description = "Username atau nama organisasi GitHub pemilik repositori"
  type        = string
  default     = "amosbaringbing"
}

variable "github_repo" {
  description = "Nama repositori GitHub yang diizinkan mengakses AWS"
  type        = string
  default     = "devops-projects"
}

variable "role_name" {
  description = "Nama IAM Role yang diasumsikan oleh GitHub Actions"
  type        = string
  default     = "github-actions-oidc-role"
}

variable "policy_arns" {
  description = "Daftar ARN IAM Managed Policy yang dilampirkan ke role"
  type        = list(string)
  default     = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
}
