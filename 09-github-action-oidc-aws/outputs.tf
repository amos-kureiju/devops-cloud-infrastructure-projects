output "oidc_provider_arn" {
  description = "ARN dari GitHub OIDC Identity Provider di AWS IAM"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "github_actions_role_arn" {
  description = "ARN IAM Role untuk dikonfigurasi pada workflow GitHub Actions"
  value       = aws_iam_role.github_actions.arn
}
