provider "aws" {
  region = "us-east-1"

  assume_role {
    role_arn     = "arn:aws:iam::571721033323:role/terraform-admin"
    session_name = "terraform-access"
  }
}

terraform {
  required_version = "~>1.14"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.34.0"
    }
  }
  backend "s3" {
    bucket       = "terraform-dev-state-bucket-571721033323-us-east-1-an"
    key          = "envs/dev/infra/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}