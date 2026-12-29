# main.tf — AWS infrastructure defined as code (Terraform)
# The pipeline scans this for security misconfigurations.

provider "aws" {
  region = "eu-west-2"
}

resource "aws_s3_bucket" "demo" {
  bucket = "heinz-devsecops-demo-bucket"
}
