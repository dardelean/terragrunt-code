variable "name_prefix" {
  type = string
}

variable "vpc_cidr"  { 
  type = string
  description = "CIDR block for the VPC"
  default = "10.10.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "tags" {
  type = map(string)
}

variable "env" {
  description = "Environment name"
  type        = string
}