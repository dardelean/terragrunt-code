include { path = find_in_parent_folders() }

dependency "vpc" {
  config_path = "../vpc"
  mock_outputs_allowed_terraform_commands = ["validate", "plan", "init"]
  mock_outputs = {
    vpc_id             = "vpc-000000"
    public_subnet_ids  = ["subnet-0001", "subnet-0002"]
    default_sg_id      = "sg-000000"
  }
}

terraform {
  source = "../../../modules/app"
}

locals {
  parent = read_terragrunt_config(find_in_parent_folders())
}

inputs = {
  name_prefix    = "demo-dev"
  instance_type  = "t3.micro"
  # Put the instance in the 1st public subnet:
  subnet_id      = dependency.vpc.outputs.public_subnet_ids[0]
  vpc_id         = dependency.vpc.outputs.vpc_id
  allowed_cidrs  = ["0.0.0.0/0"]  # SSH/HTTP demo
  env   = "dev"
  tags  = merge({ Environment = "dev" }, local.parent.locals.common_tags)
}
