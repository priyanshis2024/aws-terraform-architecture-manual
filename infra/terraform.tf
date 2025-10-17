# Provider creation
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.14.1"
    }
  }

  backend "s3" {
    bucket         = "ad-state-file"
    key            = "terraform.tfstate"
    dynamodb_table = "ad-state-lock"
    region         = "ap-south-1"
    profile        = "ad-sandbox"
  }

  required_version = "1.13.2"
}
