module "iam_user_${{ values.username | replace("-", "_") | replace(".", "_") }}" {
  source = "../../../../modules/aws-iam-user"

  username      = "${{ values.username }}"
  policy_arn    = "${{ values.policy_arn }}"
  requested_by  = "${{ values.requested_by }}"
  justification = "${{ values.justification }}"
}
