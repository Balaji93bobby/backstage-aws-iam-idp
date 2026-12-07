locals {
  yaml_files = fileset("${path.module}/../../../../iam-requests", "*.yaml")
  parsed     = [for f in local.yaml_files : yamldecode(file("${path.module}/../../../../iam-requests/${f}"))]

  # Flatten all active users across all ticket YAML files
  flat_users = flatten([
    for req in local.parsed : [
      for u in lookup(req, "users", []) : {
        username      = u.username
        policy_arns   = lookup(u, "policy_arns", [])
        requested_by  = lookup(req, "requested_by", "backstage-guest")
        justification = lookup(req, "justification", "IDP managed")
      }
      if lookup(u, "active", true) == true
    ]
  ])

  users_map = { for u in local.flat_users : u.username => u }
}

module "iam_users" {
  for_each = local.users_map
  source   = "../../../modules/aws-iam-user"

  username      = each.value.username
  policy_arns   = each.value.policy_arns
  requested_by  = each.value.requested_by
  justification = each.value.justification
}

moved {
  from = module.iam_user_backstage_test_user
  to   = module.iam_users["backstage-test-user"]
}
