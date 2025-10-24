include { path = find_in_parent_folders() }

terraform {
  source = "../../../modules/vpc"
}

inputs = {
  name_prefix = "demo-prod"
  vpc_cidr    = "10.20.0.0/16"
  public_subnet_cidrs = ["10.20.1.0/24", "10.20.2.0/24"]
  env   = "dev"
  tags  = merge({ Environment = "dev" }, local.parent.locals.common_tags)
}
