variable "project_name" {
  type    = string
  default = "eks-platform"
}

variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "cluster_name" {
  type    = string
  default = "prod-eks"
}

variable "kubernetes_version" {
  type    = string
  default = "1.31"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "azs" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}

variable "github_owner" {
  type    = string
  default = "akhilesh07180"
}

variable "allowed_github_repos" {
  type    = list(string)
  default = ["devsecops-argo-rollouts"]
}

variable "ecr_repositories" {
  type    = list(string)
  default = ["sample-api"]
}

variable "capacity_type" {
  type    = string
  default = "SPOT"
}

variable "instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}

variable "desired_size" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}
