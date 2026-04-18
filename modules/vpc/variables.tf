variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}
