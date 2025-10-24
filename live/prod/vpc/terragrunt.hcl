include { path = find_in_parent_folders() }

terraform {
  source = "../../../modules/vpc"
}

locals {
  parent = read_terragrunt_config(find_in_parent_folders())
}

inputs = {
  name_prefix = "demo-prod"
  vpc_cidr    = "10.20.0.0/16"
  public_subnet_cidrs = ["10.20.1.0/24", "10.20.2.0/24"]
  env   = "prod"
  tags  = merge({ Environment = "prod" }, local.parent.locals.common_tags)
}
