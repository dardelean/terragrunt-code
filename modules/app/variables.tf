variable "name_prefix" { 
  type = string 
}
variable "instance_type" { 
  type = string 
}
variable "subnet_id"     { 
  type = string 
}
variable "vpc_id"        { 
  type = string 
}
variable "allowed_cidrs" { 
  type = list(string) 
}
variable "tags"          { 
  type = map(string) 
}
variable "env"          { 
  type = string 
}