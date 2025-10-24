include { 
  path = find_in_parent_folders() 
}

terraform {
  source = "../../../modules/vpc"
}

locals {
  parent = read_terragrunt_config(find_in_parent_folders())
}

inputs = {
  name_prefix = "demo-dev"
  vpc_cidr    = "10.10.0.0/16"
  public_subnet_cidrs = ["10.10.1.0/24", "10.10.2.0/24"]
  env   = "dev"
  tags  = local.parent.locals.common_tags
}