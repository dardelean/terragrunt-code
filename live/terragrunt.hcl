locals {
  # Change these to your AWS account/region/resources
  aws_region       = "eu-central-1"
  state_bucket     = "dardelean-tfstate"   # must exist
  #state_lock_table = "tf-locks-example"               # must exist
  common_tags = {
    Project = "terragrunt-multi-env-demo"
    Owner   = "darde@softserveinc.com"
  }
}

# Remote state for every child; key is auto based on folder path.
remote_state {
  backend = "s3"
  config = {
    bucket         = local.state_bucket
    region         = local.aws_region
    encrypt        = true
    #dynamodb_table = local.state_lock_table
    key            = "${path_relative_to_include()}/terraform.tfstate"
  }
}

# Make sure each child has a backend block Terraform can "fill in"
generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<-EOT
    terraform {
      backend "s3" {}
    }
  EOT
}

# Generate standard provider + versions files into every child module
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<-EOT
    terraform {
      required_version = ">= 1.5.0"
      required_providers {
        aws = {
          source  = "hashicorp/aws"
          version = ">= 5.0"
        }
      }
    }
    provider "aws" {
      region = "${local.aws_region}"
      profile = "default"
    }
  EOT
}

# # Optional: pass common tags or vars to all children
# inputs = {

# }