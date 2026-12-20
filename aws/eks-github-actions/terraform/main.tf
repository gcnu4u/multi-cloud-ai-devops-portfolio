terraform { required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } } }
provider "aws" { region = var.region }
variable "region" { type = string, default = "us-east-1" }
variable "cluster_name" { type = string, default = "portfolio-eks" }
variable "subnet_ids" { type = list(string) }
variable "github_repo" { type = string, description = "owner/repo allowed to assume deploy role" }

resource "aws_eks_cluster" "this" {
  name = var.cluster_name
  role_arn = aws_iam_role.cluster.arn
  vpc_config { subnet_ids = var.subnet_ids, endpoint_private_access = true }
  enabled_cluster_log_types = ["api", "audit", "authenticator"]
}
resource "aws_iam_role" "cluster" {
  name = "${var.cluster_name}-cluster"
  assume_role_policy = jsonencode({Version="2012-10-17",Statement=[{Effect="Allow",Principal={Service="eks.amazonaws.com"},Action="sts:AssumeRole"}]})
}
resource "aws_iam_role_policy_attachment" "cluster" {
  role = aws_iam_role.cluster.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}
# GitHub OIDC deploy role: trust only this repo's main branch (configure OIDC provider once per account).
data "aws_iam_policy_document" "gha_trust" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals { type = "Federated", identifiers = ["arn:aws:iam::123456789012:oidc-provider/token.actions.githubusercontent.com"] }
    condition {
      test = "StringEquals"; variable = "token.actions.githubusercontent.com:aud"; values = ["sts.amazonaws.com"]
    }
    condition {
      test = "StringLike"; variable = "token.actions.githubusercontent.com:sub"
      values = ["repo:${var.github_repo}:ref:refs/heads/main"]
    }
  }
}
output "cluster_name" { value = aws_eks_cluster.this.name }
