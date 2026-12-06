# Self-Service Cloud IAM IDP (Backstage + Self-Hosted GitLab CE + Terraform on Kubernetes)

An end-to-end **Internal Developer Platform (IDP)** reference implementation demonstrating automated, approval-gated **AWS IAM provisioning** using **Backstage Scaffolder**, **self-hosted GitLab CE**, **Kubernetes-native GitLab Runners (`kind`)¢*, and **Terraform**.

## Architecture & GitOps Workflow

```mermaid
flowchart LR
    Dev[Developer] -->|1. Submits IAM Request Form| BS[Backstage Scaffolder]
    BS -->|2. Renders HCL & Opens MR| GL[Self-Hosted GitLab CE]
    GL -->|3. Triggers MR Pipeline| Runner[GitLab Runner on kind K8s]
    Runner -->|4. Posts terraform plan| GL
    Lead[Platform Engineer] -->|5. Approves & Merges MR| GL
    GL -->|6. Triggers Apply Pipeline| Runner
    Runner -->|7. Provisions User & Policy| AWS[(AWS IAM + S3 State)]
```

## Key Engineering & Security Guardrails

- **No Direct Cloud Mutation:** Backstage only opens a GitLab Merge Request (`publish:gitlab:merge-request`); it holds zero AWS credentials.
- **Conflict-Free State Isolation:** Each request generates an isolated file (`iam-requests/iam-<user>.tf`) backed by an encrypted S3 remote backend.
- **Least-Privilege Enum Guardrails:** Backstage restricts `policy_arn` choices to pre-approved read-only managed policies and enforces `/idp-managed/` IAM paths + audit tags (`RequestedBy`, `Justification`).
- **Ephemeral K8s CI Runners:** GitLab Runner runs inside a local `kind` cluster (`gitlab-runner` namespace) and spawns isolated `hashicorp/terraform:1.9.8` pods per job.
