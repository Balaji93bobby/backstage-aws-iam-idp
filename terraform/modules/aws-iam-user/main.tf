resource "aws_iam_user" "this" {
  name = var.username
  path = "/idp-managed/"

  tags = {
    ManagedBy     = "Backstage-Terraform"
    RequestedBy   = var.requested_by
    Justification = var.justification
  }
}

resource "aws_iam_user_policy_attachment" "this" {
  user       = aws_iam_user.this.name
  policy_arn = var.policy_arn
}
