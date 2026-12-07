locals {
  yaml_files = fileset("${path.module}/../../../../iam-requests", "*.yaml")
  parsed     = [for f in local.yaml_files : yamldecode(file("${path.module}/../../../../iam-requests/${f}"))]

  # Collect all usernames marked for decommissioning across all decommission-*.yaml files
  decommissioned_users = toset(flatten([
    for req in local.parsed : lookup(req, "decommission_usernames", [])
  ]))

  # Flatten all active, non-decommissioned users across all ticket YAML files
  flat_users = flatten([
    for req in local.parsed : [
      for u in lookup(req, "users", []) : {
        username      = u.username
        policy_arns   = lookup(u, "policy_arns", [])
        requested_by  = lookup(req, "requested_by", "backstage-guest")
        justification = lookup(req, "justification", "IDP managed")
      }
      if lookup(u, "active", true) == true && !contains(local.decommissioned_users, u.username)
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
