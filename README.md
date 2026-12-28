# Production AWS EKS Platform with Modular Terraform (`aws-eks-terraform-platform`)

Modular, production-ready **Terraform** infrastructure provisioning a **Multi-AZ AWS VPC**, **Amazon EKS (v1.31)** with **IRSA (IAM Roles for Service Accounts)**, **Keyless GitHub Actions OIDC**, **Immutable AWS ECR**, and **S3 + DynamoDB Remote State Locking**.

---

## Architecture

```mermaid
flowchart TB
  GH["GitHub Actions (PR / Main)"] -->|"OIDC (sts:AssumeRoleWithWebIdentity)"| IAM["IAM Role: github-ecr-push"]
  IAM -->|"Immutable Tags + scanOnPush"| ECR["AWS ECR Repositories"]

  TF["Terraform (environments/prod)"] -->|"Remote State + Lock"| S3["S3 State Bucket + DynamoDB Lock"]
  TF --> VPC["Multi-AZ VPC (Public + Private Subnets + NAT)"]
  VPC --> EKS["EKS Control Plane (v1.31) + Control Plane Logs"]
  EKS --> NG["Managed Node Group (Private Subnets, SPOT)"]
  EKS --> IRSA["EKS OIDC Provider (IRSA)"]
  IRSA -->|"Zero Static Keys"| ESO["External Secrets Operator -> Secrets Manager / SSM"]
```

---

## Modules & Structure

```text
aws-eks-terraform-platform/
├── .github/workflows/terraform-ci.yml   # fmt, validate, tflint, checkov on every PR
├── bootstrap/                           # S3 state bucket (versioned/encrypted) + DynamoDB LockID table
├── modules/
│   ├── vpc/                             # Multi-AZ VPC, IGW, NAT, public/private subnets + EKS ELB tags
│   ├── ecr-oidc/                        # Immutable ECR repos, lifecycle policy, GitHub OIDC role
│   └── eks/                             # EKS 1.31, private node group, core addons, IRSA role for ESO
└── environments/
    └── prod/                            # Root module wiring vpc + ecr-oidc + eks
```

---

## Key Production Decisions

1. **Remote State & Locking (`bootstrap/`):** S3 bucket with versioning, AES-256 encryption, and `public_access_block`, paired with a `PAY_PER_REQUEST` DynamoDB table (`LockID`) to prevent concurrent state corruption.
2. **Private Worker Nodes:** EKS managed node groups run in **private subnets** behind a NAT Gateway, while public subnets carry `kubernetes.io/role/elb = 1` for ingress load balancers.
3. **Zero Static AWS Keys (OIDC + IRSA):**
   - **CI → ECR:** GitHub Actions assumes `github-ecr-push` via OIDC (`repo:<owner>/<repo>:*`).
   - **Pods → AWS:** EKS OIDC enables **IRSA** so External Secrets Operator reads AWS Secrets Manager/SSM without static IAM keys.
4. **Immutable ECR + Cost Optimization:** `IMMUTABLE` image tags, `scanOnPush = true`, automated lifecycle cleanup (keep last 5 tagged images), and `SPOT` capacity type on EKS nodes.

---

## Quick Start

```bash
# 1. Bootstrap remote state (once per AWS account)
cd bootstrap
terraform init
terraform apply -var="aws_account_id=123456789012"

# 2. Validate & plan prod environment
cd ../environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan
```
