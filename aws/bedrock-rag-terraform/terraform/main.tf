terraform {
  required_version = ">= 1.5"
  required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
}
provider "aws" { region = var.region }
variable "region" { type = string, default = "us-east-1" }
variable "prefix" { type = string, default = "bedrock-rag" }
variable "collection_arn" { type = string, description = "OpenSearch Serverless collection ARN" }
variable "model_id" { type = string, default = "anthropic.claude-3-5-sonnet-20241022-v2:0" }

resource "aws_s3_bucket" "docs" { bucket = "${var.prefix}-docs" }
resource "aws_s3_bucket_public_access_block" "docs" {
  bucket = aws_s3_bucket.docs.id
  block_public_acls = true; block_public_policy = true
  ignore_public_acls = true; restrict_public_buckets = true
}
data "aws_iam_policy_document" "lambda" {
  statement {
    actions = ["bedrock:InvokeModel", "bedrock:Converse"]
    resources = ["arn:aws:bedrock:${var.region}::foundation-model/${var.model_id}"]
  }
  statement { actions = ["aoss:APIAccessAll"], resources = [var.collection_arn] }
  statement {
    actions = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.docs.arn}/docs/*"]
  }
  statement {
    actions = ["logs:CreateLogStream", "logs:PutLogEvents"]
    resources = ["arn:aws:logs:${var.region}:*:log-group:/aws/lambda/${var.prefix}:*"]
  }
}
resource "aws_iam_role" "lambda" {
  name = "${var.prefix}-lambda"
  assume_role_policy = jsonencode({ Version="2012-10-17", Statement=[{Effect="Allow",Principal={Service="lambda.amazonaws.com"},Action="sts:AssumeRole"}] })
}
resource "aws_iam_role_policy" "lambda" {
  role = aws_iam_role.lambda.id
  policy = data.aws_iam_policy_document.lambda.json
}
# Lambda + API Gateway: package app/ as zip in CI; for long-running/streaming, run same handler on ECS Fargate.
output "docs_bucket" { value = aws_s3_bucket.docs.id }
output "lambda_role_arn" { value = aws_iam_role.lambda.arn }
