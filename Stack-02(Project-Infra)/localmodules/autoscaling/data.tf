data "aws_ami" "linux_2023" {
  most_recent = true

  filter {
    name   = "name"
    values = ["al2023-ami-2023.10.20260302.1-kernel-6.1-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["137112412989"] #check owner id for amazon linux 2023
}

data "aws_ssm_parameter" "rds_db_password" {
  name            = var.rds_db_parameter_name
  with_decryption = true
}

data "terraform_remote_state" "app_buckets" {
  backend = "s3"

  config = {
    bucket = "terraform-dev-state-bucket-571721033323-us-east-1-an" #check bucket name
    key    = "envs/dev/app/terraform.tfstate"
    region = "us-east-1"
  }
}